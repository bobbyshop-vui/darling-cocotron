// NSScrollView API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSClipView.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSCursor.h>
#import <AppKit/NSGraphics.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSRulerView.h>
#import <AppKit/NSScrollView.h>
#import <AppKit/NSScroller.h>
#import <AppKit/NSWindow.h>
#import <Foundation/NSByteOrder.h>
#import <Foundation/NSKeyedArchiver.h>
#import <objc/runtime.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSScrollViewAdditions : NSObject {
@public
    NSScrollViewFindBarPosition _findBarPosition;
    NSEdgeInsets _scrollerInsets;
}
@end

@implementation _NSScrollViewAdditions
@end

static _NSScrollViewAdditions *_NSScrollViewAdditionsOf(NSScrollView *object)
{
    static char key;
    _NSScrollViewAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSScrollViewAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _findBarPosition (_NSScrollViewAdditionsOf(self)->_findBarPosition)
#define _scrollerInsets (_NSScrollViewAdditionsOf(self)->_scrollerInsets)

static const char NSScrollViewAutoforwardsScrollWheelEventsKey;

@implementation NSScrollView (Additions)

- (void) _setCanAnimateScrolls: (BOOL) canAnimate {
}

- (void) _tileIfNeeded {
    [self tile];
}

- (BOOL) autoforwardsScrollWheelEvents {
    return [objc_getAssociatedObject(
            self, &NSScrollViewAutoforwardsScrollWheelEventsKey) boolValue];
}

- (NSScrollViewFindBarPosition) findBarPosition {
    return _findBarPosition;
}

- (void) flashScrollers {
    // Only overlay scrollers fade in and out; legacy scrollers are always
    // visible so there is nothing to flash.
    if (_scrollerStyle != NSScrollerStyleOverlay)
        return;
    [_verticalScroller setNeedsDisplay: YES];
    [_horizontalScroller setNeedsDisplay: YES];
}

- (NSEdgeInsets) scrollerInsets {
    return _scrollerInsets;
}

- (void) setAutoforwardsScrollWheelEvents: (BOOL) autoforwards {
    objc_setAssociatedObject(self, &NSScrollViewAutoforwardsScrollWheelEventsKey,
                             [NSNumber numberWithBool: autoforwards],
                             OBJC_ASSOCIATION_RETAIN);
}

- (void) setFindBarPosition: (NSScrollViewFindBarPosition) position {
    _findBarPosition = position;
    [self tile];
}

- (void) setScrollerInsets: (NSEdgeInsets) insets {
    // (views set them while tiling)
    if (insets.top == _scrollerInsets.top && insets.left == _scrollerInsets.left &&
        insets.bottom == _scrollerInsets.bottom && insets.right == _scrollerInsets.right)
        return;

    _scrollerInsets = insets;
    [self tile];
}

@end
