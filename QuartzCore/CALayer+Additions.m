// CALayer API that applications such as Xcode use.

#import <objc/runtime.h>
#include <string.h>
#import <Foundation/NSDictionary.h>
#import <QuartzCore/CAAnimation.h>
#import <QuartzCore/CALayer.h>
#import <QuartzCore/CALayerContext.h>
#import <QuartzCore/CAScrollLayer.h>
#import <QuartzCore/CATransaction.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _CALayerAdditions : NSObject {
@public
    NSMutableDictionary * _attributes;
}
@end

@implementation _CALayerAdditions

- (void)dealloc
{
    [_attributes release];
    [super dealloc];
}

@end

static _CALayerAdditions *_CALayerAdditionsOf(CALayer *object)
{
    static char key;
    _CALayerAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_CALayerAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _attributes (_CALayerAdditionsOf(self)->_attributes)

static NSMutableDictionary *CALayerDynamicKeys = nil;
static NSString *const CALayerHostViewKey = @"__darlingHostView";

static CGPoint CALayerPointFromSuperlayer(CALayer *layer, CGPoint point) {
    CGRect bounds = [layer bounds];
    CGPoint anchor = [layer anchorPoint];
    CGPoint position = [layer position];
    point.x -= position.x - bounds.origin.x - bounds.size.width * anchor.x;
    point.y -= position.y - bounds.origin.y - bounds.size.height * anchor.y;
    return point;
}

@implementation CALayer (Additions)

- (id) NS_view {
    return [[_attributes objectForKey: CALayerHostViewKey]
            nonretainedObjectValue];
}

- (BOOL) containsPoint: (CGPoint) point {
    return CGRectContainsPoint(_bounds, point);
}

- (CALayer *) hitTest: (CGPoint) point {
    if ([self isHidden])
        return nil;
    CGPoint local = CALayerPointFromSuperlayer(self, point);
    if (![self containsPoint: local])
        return nil;
    for (CALayer *sublayer in [_sublayers reverseObjectEnumerator]) {
        CALayer *hit = [sublayer hitTest: local];
        if (hit != nil)
            return hit;
    }
    return self;
}

- (CGSize) preferredFrameSize {
    id manager = [self layoutManager];
    if ([manager respondsToSelector: @selector(preferredSizeOfLayer:)])
        return [manager preferredSizeOfLayer: self];
    return _bounds.size;
}

- (void) renderInContext: (CGContextRef) context {
    if ([self isHidden])
        return;
    CGColorRef background = [self backgroundColor];
    if (background != NULL) {
        CGContextSaveGState(context);
        CGContextSetFillColorWithColor(context, background);
        CGContextFillRect(context, _bounds);
        CGContextRestoreGState(context);
    }
    [self drawInContext: context];
    for (CALayer *sublayer in _sublayers) {
        CGRect frame = [sublayer frame];
        CGRect bounds = [sublayer bounds];
        CGContextSaveGState(context);
        CGContextTranslateCTM(context, frame.origin.x - bounds.origin.x,
                              frame.origin.y - bounds.origin.y);
        [sublayer renderInContext: context];
        CGContextRestoreGState(context);
    }
}

- (void) scrollPoint: (CGPoint) point {
    for (CALayer *layer = _superlayer; layer != nil; layer = layer->_superlayer) {
        if ([layer isKindOfClass: [CAScrollLayer class]]) {
            CGPoint target = [self convertPoint: point toLayer: layer];
            [(CAScrollLayer *) layer scrollToPoint: target];
            return;
        }
    }
}

@end
