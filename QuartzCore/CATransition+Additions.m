// CATransition API that applications such as Xcode use.

#import <QuartzCore/CATransition.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _CATransitionAdditions : NSObject {
@public
    id _filter;
}
@end

@implementation _CATransitionAdditions

- (void)dealloc
{
    [_filter release];
    [super dealloc];
}

@end

static _CATransitionAdditions *_CATransitionAdditionsOf(CATransition *object)
{
    static char key;
    _CATransitionAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_CATransitionAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _filter (_CATransitionAdditionsOf(self)->_filter)

@implementation CATransition (Additions)

- (id) filter {
    return _filter;
}

- (void) setFilter: (id) value {
    value = [value retain];
    [_filter release];
    _filter = value;
}

@end
