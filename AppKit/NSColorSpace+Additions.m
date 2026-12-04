// NSColorSpace API that applications such as Xcode use.

#import <AppKit/NSColorSpace.h>
#import <Foundation/NSRaise.h>
#import <AppKit/NSBezierPath.h>
#import <AppKit/NSBitmapImageRep.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSColorList.h>
#import <AppKit/NSFont.h>
#import <AppKit/NSFontDescriptor.h>
#import <AppKit/NSGlyphInfo.h>
#import <AppKit/NSGradient.h>
#import <AppKit/NSImage.h>
#import <AppKit/NSParagraphStyle.h>
#import <AppKit/NSShadow.h>
#import <AppKit/NSSound.h>
#import <AppKit/NSTextStorage.h>
#import <AppKit/NSTextTab.h>
#import <Foundation/NSAffineTransform.h>
#import <Foundation/NSCharacterSet.h>
#import <Foundation/NSCoder.h>
#import <Foundation/NSDictionary.h>
#import <Foundation/NSException.h>
#import <Foundation/NSFileWrapper.h>
#import <Foundation/NSNumber.h>
#import <Foundation/NSString.h>
#import <Foundation/NSSet.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSColorSpaceAdditions : NSObject {
@public
    NSString * _localizedName;
}
@end

@implementation _NSColorSpaceAdditions

- (void)dealloc
{
    [_localizedName release];
    [super dealloc];
}

@end

static _NSColorSpaceAdditions *_NSColorSpaceAdditionsOf(NSColorSpace *object)
{
    static char key;
    _NSColorSpaceAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSColorSpaceAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _localizedName (_NSColorSpaceAdditionsOf(self)->_localizedName)

@implementation NSColorSpace (Additions)

+ (BOOL) supportsSecureCoding {
    return YES;
}

- initWithCoder: (NSCoder *) coder {
    CGColorSpaceRef cgSpace = CGColorSpaceCreateWithName(kCGColorSpaceSRGB);
    if (cgSpace == NULL)
        cgSpace = CGColorSpaceCreateDeviceRGB();
    self = [self initWithCGColorSpace: cgSpace];
    CGColorSpaceRelease(cgSpace);
    [_localizedName release];
    _localizedName = [@"sRGB IEC61966-2.1" copy];
    return self;
}

@end
