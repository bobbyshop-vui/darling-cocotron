// NSWindow API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSButton.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSColorSpace.h>
#import <AppKit/NSCursor.h>
#import <AppKit/NSDisplay.h>
#import <AppKit/NSDraggingManager.h>
#import <AppKit/NSEvent.h>
#import <AppKit/NSEvent_CoreGraphics.h>
#import <AppKit/NSGraphics.h>
#import <AppKit/NSImage.h>
#import <AppKit/NSMainMenuView.h>
#import <AppKit/NSMenu.h>
#import <AppKit/NSMenuItem.h>
#import <AppKit/NSPanel.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSScreen.h>
#import <AppKit/NSSheetContext.h>
#import <AppKit/NSTextView.h>
#import <AppKit/NSThemeFrame.h>
#import <AppKit/NSToolTipWindow.h>
#import <AppKit/NSToolbar.h>
#import <AppKit/NSTrackingArea.h>
#import <AppKit/NSView.h>
#import <AppKit/NSWindow-Private.h>
#import <AppKit/NSWindow.h>
#import <AppKit/NSWindowAnimationContext.h>
#import <AppKit/NSWindowTab.h>
#import <AppKit/NSLayoutGuide.h>
#import <Foundation/NSURL.h>
#import <ApplicationServices/ApplicationServices.h>
#import <CoreGraphics/CGWindow.h>
#import <objc/runtime.h>
#import <AppKit/NSViewController.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSWindowAdditions : NSObject {
@public
    NSMutableArray * _queuedSheets;
}
@end

@implementation _NSWindowAdditions

- (void)dealloc
{
    [_queuedSheets release];
    [super dealloc];
}

@end

static _NSWindowAdditions *_NSWindowAdditionsOf(NSWindow *object)
{
    static char key;
    _NSWindowAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSWindowAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _queuedSheets (_NSWindowAdditionsOf(self)->_queuedSheets)

static const char NSWindowFullScreenPresentationOptionsKey;
static char NSWindowPerformingRestorationKey;

@implementation NSWindow (Additions)

- (NSApplicationPresentationOptions) _fullScreenPresentationOptions {
    return [objc_getAssociatedObject(self,
            &NSWindowFullScreenPresentationOptionsKey) unsignedIntegerValue];
}

- (void) _setFullScreenPresentationOptions:
        (NSApplicationPresentationOptions) options {
    objc_setAssociatedObject(self, &NSWindowFullScreenPresentationOptionsKey,
                             [NSNumber numberWithUnsignedInteger: options],
                             OBJC_ASSOCIATION_RETAIN);
}

- (void) _setIsPerformingRestoration: (BOOL) flag {
    objc_setAssociatedObject(self, &NSWindowPerformingRestorationKey,
                             flag ? [NSNumber numberWithBool: YES] : nil,
                             OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void) closeWindowAsTab: (id) sender {
    NSWindowTabGroup *group = _tabGroup;
    [self performClose: sender];
    if (group != nil && [[group windows] count] > 1 && _tabGroup == group)
        [group removeWindow: self];
}

- (BOOL) isResizable {
    return (_styleMask & NSWindowStyleMaskResizable) != 0;
}

- (BOOL) validateUserInterfaceItem: (id<NSValidatedUserInterfaceItem>) item {
    SEL action = [item action];

    return action != NULL && [self respondsToSelector: action];
}

@end
