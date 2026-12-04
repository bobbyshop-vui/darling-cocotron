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
