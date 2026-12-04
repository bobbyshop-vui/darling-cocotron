/*
 * Additional CoreGraphics exports used by lazily-bound Xcode clients.
 * Keep unsupported backend operations benign: Darling has no ColorSync,
 * IOSurface, or window-server implementation in this layer.
 */

#import <CoreFoundation/CoreFoundation.h>
#import <CoreGraphics/CGAffineTransform.h>
#import <CoreGraphics/CGColor.h>
#import <CoreGraphics/CGColorSpace.h>
#import <CoreGraphics/CGContext.h>
#import <CoreGraphics/CGDataConsumer.h>
#import <CoreGraphics/CGDataProvider.h>
#import <CoreGraphics/CGEvent.h>
#import <CoreGraphics/CGEventSource.h>
#import <CoreGraphics/CGGeometry.h>
#import <CoreGraphics/CGImage.h>
#import <CoreGraphics/CGPDFContext.h>
#import <CoreGraphics/CGPDFPage.h>
#import <CoreGraphics/CGPath.h>
#import <Onyx2D/O2Color.h>
#import <Onyx2D/O2ColorSpace.h>
#import <Onyx2D/O2Context.h>
#import <Onyx2D/O2DataProvider.h>
#import <Onyx2D/O2Image.h>
#import <Onyx2D/O2MutablePath.h>
#import <Onyx2D/O2Path.h>
#import "CGConversions.h"

#include <math.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/* The local header provides this as a static inline macro, but the Apple ABI
 * exports an out-of-line symbol which clients may bind lazily. */
#undef CGPointApplyAffineTransform

typedef const struct CGColorTransform *CGColorTransformRef;

@interface O2ColorSpace (XcodeLazySymbols)
- (CFStringRef)xcodeLazyColorSpaceName;
@end

@implementation O2ColorSpace (XcodeLazySymbols)
- (CFStringRef)xcodeLazyColorSpaceName {
    return _name;
}
@end

@interface O2LazySequentialProvider : O2DataProvider {
    void *_lazyInfo;
    CGDataProviderReleaseInfoCallback _lazyReleaseInfo;
    void *_lazyOwnedBytes;
}
- (id)initWithInfo:(void *)info
       releaseInfo:(CGDataProviderReleaseInfoCallback)releaseInfo
        ownedBytes:(void *)bytes
            length:(size_t)length;
@end

@implementation O2LazySequentialProvider
- (id)initWithInfo:(void *)info
       releaseInfo:(CGDataProviderReleaseInfoCallback)releaseInfo
        ownedBytes:(void *)bytes
            length:(size_t)length
{
    self = [super initWithBytes:bytes length:length];
    if (self != nil) {
        _lazyInfo = info;
        _lazyReleaseInfo = releaseInfo;
        _lazyOwnedBytes = bytes;
    }
    return self;
}

- (void)dealloc {
    if (_lazyReleaseInfo != NULL)
        _lazyReleaseInfo(_lazyInfo);
    free(_lazyOwnedBytes);
    [super dealloc];
}
@end

COREGRAPHICS_EXPORT CGColorSpaceModel
CGColorSpaceGetProcessColorModel(CGColorSpaceRef space)
{
    return (space == NULL) ? kCGColorSpaceModelUnknown :
           (CGColorSpaceModel)O2ColorSpaceGetModel((O2ColorSpaceRef)space);
}

COREGRAPHICS_EXPORT bool CGColorSpaceIsWideGamutRGB(CGColorSpaceRef space) {
    CFStringRef name;
    if (space == NULL || O2ColorSpaceGetModel((O2ColorSpaceRef)space) !=
                              kO2ColorSpaceModelRGB)
        return false;
    name = [(O2ColorSpace *)space xcodeLazyColorSpaceName];
    if (name == NULL)
        return false;
    return CFEqual(name, kCGColorSpaceDisplayP3) ||
           CFEqual(name, kCGColorSpaceAdobeRGB1998) ||
           CFEqual(name, kCGColorSpaceITUR_2020) ||
           CFEqual(name, kCGColorSpaceROMMRGB) ||
           CFEqual(name, kCGColorSpaceACESCGLinear) ||
           CFEqual(name, kCGColorSpaceDCIP3);
}

COREGRAPHICS_EXPORT bool CGColorTransformConvertData(CGColorTransformRef transform, ...) {
    (void)transform;
    return false;
}

COREGRAPHICS_EXPORT void CGColorTransformRelease(CGColorTransformRef transform) {
    (void)transform;
}

COREGRAPHICS_EXPORT bool CGImageIsSubimage(CGImageRef image) {
    (void)image;
    return false;
}

COREGRAPHICS_EXPORT void *CGImageProviderCopyIOSurface(void *provider) {
    (void)provider;
    return NULL;
}

COREGRAPHICS_EXPORT bool CGPathIsEllipse(CGPathRef path, CGRect *rect) {
    CGRect bounds;
    CGPathRef ellipse;
    bool matches;
    if (rect != NULL)
        *rect = CGRectZero;
    if (path == NULL)
        return false;
    bounds = CGPathGetBoundingBox(path);
    ellipse = CGPathCreateWithEllipseInRect(bounds, NULL);
    if (ellipse == NULL)
        return false;
    matches = CGPathEqualToPath(path, ellipse);
    CGPathRelease(ellipse);
    if (matches && rect != NULL)
        *rect = bounds;
    return matches;
}

COREGRAPHICS_EXPORT int CGContextGetFontRenderingStyle(CGContextRef context) {
    (void)context;
    return 0;
}

COREGRAPHICS_EXPORT CGColorRef
CGContextGetFontSmoothingBackgroundColor(CGContextRef context)
{
    (void)context;
    return NULL;
}

COREGRAPHICS_EXPORT void CGContextSetFontRenderingStyle(CGContextRef context, ...) {
    (void)context;
}

COREGRAPHICS_EXPORT void *CGImageGetImageProvider(CGImageRef image) {
    (void)image;
    return NULL;
}

COREGRAPHICS_EXPORT bool CGPDFPageContainsWideGamutContent(CGPDFPageRef page) {
    (void)page;
    return false;
}

COREGRAPHICS_EXPORT CGColorSpaceRef CGPDFPageGetColorSpace(CGPDFPageRef page) {
    (void)page;
    return NULL;
}
