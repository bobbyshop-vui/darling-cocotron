// NSPopover API that applications such as Xcode use.

#import <AppKit/NSAppearance.h>
#import <AppKit/NSPopover.h>
#import <AppKit/NSResponder.h>
#import <AppKit/NSView.h>
#import <AppKit/NSViewController.h>
#import <Foundation/Foundation.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSPopoverAdditions : NSObject {
@public
    BOOL _detached;
}
@end

@implementation _NSPopoverAdditions
@end

static _NSPopoverAdditions *_NSPopoverAdditionsOf(NSPopover *object)
{
    static char key;
    _NSPopoverAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSPopoverAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _detached (_NSPopoverAdditionsOf(self)->_detached)

@implementation NSPopover (Additions)

- (BOOL) isDetached {
    return _detached;
}

@end
