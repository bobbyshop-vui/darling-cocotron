// NSViewBackingLayer API that applications such as Xcode use.

#import <AppKit/NSViewBackingLayer.h>
#import <AppKit/NSView.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSViewBackingLayerAdditions : NSObject {
@public
    NSView * _owningView;
    BOOL _updatingFromView;
}
@end

@implementation _NSViewBackingLayerAdditions

- (void)dealloc
{
    [_owningView release];
    [super dealloc];
}

@end

static _NSViewBackingLayerAdditions *_NSViewBackingLayerAdditionsOf(NSViewBackingLayer *object)
{
    static char key;
    _NSViewBackingLayerAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSViewBackingLayerAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _owningView (_NSViewBackingLayerAdditionsOf(self)->_owningView)
#define _updatingFromView (_NSViewBackingLayerAdditionsOf(self)->_updatingFromView)

@implementation NSViewBackingLayer (Additions)

- (id) NS_view {
    return _owningView;
}

@end
