// NSPopUpButtonCell API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSEvent.h>
#import <AppKit/NSGraphics.h>
#import <AppKit/NSGraphicsStyle.h>
#import <AppKit/NSImage.h>
#import <AppKit/NSMenu.h>
#import <AppKit/NSPopUpButtonCell.h>
#import <AppKit/NSPopUpWindow.h>
#import <AppKit/NSRaise.h>
#import <Foundation/NSKeyedArchiver.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSPopUpButtonCellAdditions : NSObject {
@public
    NSMenu * _popUpMenu;
}
@end

@implementation _NSPopUpButtonCellAdditions

- (void)dealloc
{
    [_popUpMenu release];
    [super dealloc];
}

@end

static _NSPopUpButtonCellAdditions *_NSPopUpButtonCellAdditionsOf(NSPopUpButtonCell *object)
{
    static char key;
    _NSPopUpButtonCellAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSPopUpButtonCellAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _popUpMenu (_NSPopUpButtonCellAdditionsOf(self)->_popUpMenu)

@implementation NSPopUpButtonCell (Additions)

- (void) attachPopUpWithFrame: (NSRect) cellFrame inView: (NSView *) controlView {
    // Prepare the menu so it is current when the pop up is shown.
    [[_popUpMenu delegate] menuNeedsUpdate: _popUpMenu];
    [_popUpMenu update];
}

- (void) performClickWithFrame: (NSRect) frame inView: (NSView *) controlView {
    [self attachPopUpWithFrame: frame inView: controlView];
    [self synchronizeTitleAndSelectedItem];
    if ([self action] != NULL) {
        [NSApp sendAction: [self action] to: [self target] from: controlView];
    }
}

@end
