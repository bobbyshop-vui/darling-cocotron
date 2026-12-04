// NSImageRep API that applications such as Xcode use.

#import <AppKit/NSBitmapImageRep.h>
#import <AppKit/NSGraphicsContextFunctions.h>
#import <AppKit/NSGraphicsContext.h>
#import <AppKit/NSImageRep.h>
#import <AppKit/NSPDFImageRep.h>
#import <AppKit/NSPasteboard.h>
#import <AppKit/NSRaise.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSImageRepAdditions : NSObject {
@public
    NSImageLayoutDirection _layoutDirection;
}
@end

@implementation _NSImageRepAdditions
@end

static _NSImageRepAdditions *_NSImageRepAdditionsOf(NSImageRep *object)
{
    static char key;
    _NSImageRepAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSImageRepAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _layoutDirection (_NSImageRepAdditionsOf(self)->_layoutDirection)

@implementation NSImageRep (Additions)

- (NSImageLayoutDirection) layoutDirection {
    return _layoutDirection;
}

- (void) setLayoutDirection: (NSImageLayoutDirection) direction {
    _layoutDirection = direction;
}

@end
