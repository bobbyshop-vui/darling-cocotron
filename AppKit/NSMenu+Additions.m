// NSMenu API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSEvent.h>
#import <AppKit/NSMenu.h>
#import <AppKit/NSMenuItem.h>
#import <AppKit/NSMenuView.h>
#import <AppKit/NSMenuWindow.h>
#import <AppKit/NSFont.h>
#import <AppKit/NSScreen.h>
#import <AppKit/NSMainMenuView.h>
#import <AppKit/NSSubmenuView.h>
#import <AppKit/NSWindow.h>
#import <Foundation/NSKeyedArchiver.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSMenuAdditions : NSObject {
@public
    BOOL _cancelTrackingRequested;
    id _trackingView;
    NSMenuItem * _highlightedItem;
    CGFloat _minimumWidth;
    NSMenuProperties _propertiesToUpdate;
}
@end

@implementation _NSMenuAdditions

- (void)dealloc
{
    [_trackingView release];
    [_highlightedItem release];
    [super dealloc];
}

@end

static _NSMenuAdditions *_NSMenuAdditionsOf(NSMenu *object)
{
    static char key;
    _NSMenuAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSMenuAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _cancelTrackingRequested (_NSMenuAdditionsOf(self)->_cancelTrackingRequested)
#define _trackingView (_NSMenuAdditionsOf(self)->_trackingView)
#define _highlightedItem (_NSMenuAdditionsOf(self)->_highlightedItem)
#define _minimumWidth (_NSMenuAdditionsOf(self)->_minimumWidth)
#define _propertiesToUpdate (_NSMenuAdditionsOf(self)->_propertiesToUpdate)

@implementation NSMenu (Additions)

+ (void) popUpContextMenu: (NSMenu *) menu
                withEvent: (NSEvent *) event
                  forView: (NSView *) view
                 withFont: (NSFont *) font
{
    // Views without a context menu pass nil (menuForEvent: returned nil).
    if (menu == nil)
        return;

    NSFont *savedFont = [[menu->_font retain] autorelease];

    if (font != nil)
        [menu setFont: font];

    NSPoint point = [event locationInWindow];
    NSWindow *window = [event window];

    [menu _popUpWithEvent: event
                 atScreenPoint: [window convertBaseToScreen: point]
                  alignedToItem: nil];

    if (font != nil)
        [menu setFont: savedFont];
}

- (BOOL) _popUpWithEvent: (NSEvent *) event
           atScreenPoint: (NSPoint) screenPoint
           alignedToItem: (NSMenuItem *) alignItem
{
    BOOL result = NO;

    [self update];
    if ([[self itemArray] count] == 0 || event == nil)
        return NO;

    NSMenuWindow *menuWindow = [[NSMenuWindow alloc] initWithMenu: self];
    NSMenuView *menuView = [menuWindow menuView];
    NSMenuItem *item;

    if (alignItem != nil) {
        NSInteger index = [[menuView visibleItemArray] indexOfObjectIdenticalTo: alignItem];

        if (index != NSNotFound) {
            NSRect itemRect = [menuView rectOfItemAtIndex: index];
            screenPoint.y -= NSMinY(itemRect);
        }
    }

    [menuWindow setReleasedWhenClosed: YES];
    [menuWindow setFrameTopLeftPoint: screenPoint];
    [menuWindow orderFront: nil];

    _cancelTrackingRequested = NO;
    _trackingView = menuView;
    [[NSNotificationCenter defaultCenter]
            postNotificationName: NSMenuDidBeginTrackingNotification
                          object: self];

    item = [menuView trackForEvent: event];

    _trackingView = nil;
    _cancelTrackingRequested = NO;
    [self _setHighlightedItem: nil];
    [[NSNotificationCenter defaultCenter]
            postNotificationName: NSMenuDidEndTrackingNotification
                          object: self];

    [menuWindow close];

    if (item != nil) {
        [NSApp sendAction: [item action] to: [item target] from: item];
        result = YES;
    }

    return result;
}

- (void) _setHighlightedItem: (NSMenuItem *) item {
    if (_highlightedItem == item)
        return;

    _highlightedItem = item;

    if ([_delegate respondsToSelector: @selector(menu:willHighlightItem:)])
        [_delegate menu: self willHighlightItem: item];
}

- (NSMenuItem *) highlightedItem {
    return _highlightedItem;
}

- (CGFloat) minimumWidth {
    return _minimumWidth;
}

- (NSMenuProperties) propertiesToUpdate {
    return _propertiesToUpdate;
}

- (void) setMinimumWidth: (CGFloat) width {
    _minimumWidth = width;
}

@end
