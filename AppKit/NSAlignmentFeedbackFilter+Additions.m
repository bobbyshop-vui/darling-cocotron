// NSAlignmentFeedbackFilter API that applications such as Xcode use.

#import <AppKit/NSHaptics.h>
#import <AppKit/NSEvent.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSAlignmentFeedbackFilterAdditions : NSObject {
@public
    NSEvent * _lastEvent;
}
@end

@implementation _NSAlignmentFeedbackFilterAdditions

- (void)dealloc
{
    [_lastEvent release];
    [super dealloc];
}

@end

static _NSAlignmentFeedbackFilterAdditions *_NSAlignmentFeedbackFilterAdditionsOf(NSAlignmentFeedbackFilter *object)
{
    static char key;
    _NSAlignmentFeedbackFilterAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSAlignmentFeedbackFilterAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _lastEvent (_NSAlignmentFeedbackFilterAdditionsOf(self)->_lastEvent)

@implementation NSAlignmentFeedbackFilter (Additions)

- (void) performFeedback: (NSArray *) alignmentFeedbackTokens
         performanceTime: (NSHapticFeedbackPerformanceTime) performanceTime
{
    if ([alignmentFeedbackTokens count] == 0)
        return;
    [[NSHapticFeedbackManager defaultPerformer]
            performFeedbackPattern: NSHapticFeedbackPatternAlignment
                   performanceTime: performanceTime];
}

- (void) updateWithEvent: (NSEvent *) event {
    if (event == _lastEvent)
        return;
    [_lastEvent release];
    _lastEvent = [event retain];
}

@end
