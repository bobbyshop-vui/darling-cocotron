#import <AppKit/NSAccessibility.h>
#import <AppKit/NSAccessibilityConstants.h>
#import <AppKit/NSApplication.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSGraphics.h>
#import <AppKit/NSGraphicsContextFunctions.h>
#import <AppKit/NSMenuItem.h>
#import <AppKit/NSView.h>
#import <AppKit/NSWindow.h>
#import <Foundation/Foundation.h>
#import <OpenGL/gl.h>

@interface NSObject (XcodeLazyAccessibility)
- (NSString *)accessibilityRole;
- (NSString *)accessibilitySubrole;
- (NSString *)accessibilityRoleDescription;
@end

@interface NSMenuItem (XcodeLazyKeyNames)
+ (NSDictionary *)keyNames;
@end

/* Darling has no system-wide accessibility identifier registry to unregister. */
/* This build has no AppKit menu-theme backend; draw the available flat colors. */
void NSDrawMenuItemBackground(NSRect rect, BOOL highlighted)
{
    CGContextRef context = NSCurrentGraphicsPort();
    if (!highlighted || context == NULL)
        return;

    CGContextSaveGState(context);
    [[NSColor selectedMenuItemColor] setFill];
    NSRectFill(rect);
    CGContextRestoreGState(context);
}

/* Scope-bar appearance is supplied by the unavailable system theme service. */
enum {
    XcodeLazyOpenGLFormatCacheSize = 501,
    XcodeLazyOpenGLClearFormatCache = 502,
    XcodeLazyOpenGLRetainRenderers = 503,
    XcodeLazyOpenGLResetLibrary = 504,
    XcodeLazyOpenGLUseBuildCache = 506
};

static GLint xcodeLazyOpenGLFormatCacheSize;
static GLint xcodeLazyOpenGLRetainRenderers;
static GLint xcodeLazyOpenGLUseBuildCache;

NSColor *_NSNewCatalogColor(NSString *catalogName, NSString *colorName)
{
    if (catalogName == nil || colorName == nil)
        return nil;
    return [NSColor colorWithCatalogName:catalogName colorName:colorName];
}

static CGFloat XcodeLazyMin(CGFloat lhs, CGFloat rhs)
{
    return lhs < rhs ? lhs : rhs;
}

NSRect NSDrawColorTiledRects(NSRect boundsRect, NSRect clipRect,
                             const NSRectEdge *sides,
                             NSColor * const *colors, NSInteger count)
{
    NSRect remaining = boundsRect;
    CGContextRef context = NSCurrentGraphicsPort();
    BOOL hasContext = context != NULL;
    BOOL clipped = hasContext && !NSIsEmptyRect(clipRect);
    if (hasContext)
        CGContextSaveGState(context);
    if (clipped)
        NSRectClip(clipRect);

    if (sides != NULL && colors != NULL && count > 0 &&
        hasContext) {
        for (NSInteger index = 0; index < count; ++index) {
            NSRect stripe;
            CGFloat thickness;

            switch (sides[index]) {
            case NSMinXEdge:
                thickness = XcodeLazyMin(1.0, remaining.size.width);
                stripe = NSMakeRect(remaining.origin.x, remaining.origin.y,
                                    thickness, remaining.size.height);
                remaining.origin.x += thickness;
                remaining.size.width -= thickness;
                break;
            case NSMinYEdge:
                thickness = XcodeLazyMin(1.0, remaining.size.height);
                stripe = NSMakeRect(remaining.origin.x, remaining.origin.y,
                                    remaining.size.width, thickness);
                remaining.origin.y += thickness;
                remaining.size.height -= thickness;
                break;
            case NSMaxXEdge:
                thickness = XcodeLazyMin(1.0, remaining.size.width);
                stripe = NSMakeRect(NSMaxX(remaining) - thickness,
                                    remaining.origin.y, thickness,
                                    remaining.size.height);
                remaining.size.width -= thickness;
                break;
            case NSMaxYEdge:
                thickness = XcodeLazyMin(1.0, remaining.size.height);
                stripe = NSMakeRect(remaining.origin.x,
                                    NSMaxY(remaining) - thickness,
                                    remaining.size.width, thickness);
                remaining.size.height -= thickness;
                break;
            default:
                continue;
            }

            if (colors[index] != nil && stripe.size.width > 0 &&
                stripe.size.height > 0) {
                [colors[index] setFill];
                NSRectFill(stripe);
            }
        }
    }

    if (hasContext)
        CGContextRestoreGState(context);
    return remaining;
}

void NSDrawScopeBar(NSRect rect, BOOL drawTopBorder, BOOL drawBottomBorder)
{
    (void)rect;
    (void)drawTopBorder;
    (void)drawBottomBorder;
}

NSString *_NSNameFromKeyEquivalentString(NSString *keyEquivalent)
{
    if (keyEquivalent == nil)
        return nil;

    NSDictionary *keyNames = [NSMenuItem keyNames];
    NSString *name = [keyNames objectForKey:keyEquivalent];
    return name != nil ? name : [keyEquivalent uppercaseString];
}
