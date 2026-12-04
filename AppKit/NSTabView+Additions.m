// NSTabView API that applications such as Xcode use.

#import <AppKit/NSColor.h>
#import <AppKit/NSFont.h>
#import <AppKit/NSGraphics.h>
#import <AppKit/NSGraphicsStyle.h>
#import <AppKit/NSMatrix.h>
#import <AppKit/NSPopUpButton.h> // for indexOfSelectedItem definition
#import <AppKit/NSRaise.h>
#import <AppKit/NSTabView.h>
#import <AppKit/NSTabViewItem.h>
#import <AppKit/NSWindow.h>
#import <Foundation/NSKeyedArchiver.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSTabViewAdditions : NSObject {
@public
    NSControlTint _tabViewControlTint;
}
@end

@implementation _NSTabViewAdditions
@end

static _NSTabViewAdditions *_NSTabViewAdditionsOf(NSTabView *object)
{
    static char key;
    _NSTabViewAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSTabViewAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _tabViewControlTint (_NSTabViewAdditionsOf(self)->_tabViewControlTint)

@implementation NSTabView (Additions)

- (NSControlTint) controlTint {
    return _tabViewControlTint;
}

- (void) setControlTint: (NSControlTint) tint {
    _tabViewControlTint = tint;
    [self setNeedsDisplay: YES];
}

@end
