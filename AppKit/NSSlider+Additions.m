// NSSlider API that applications such as Xcode use.

#import <AppKit/NSSlider.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSFont.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSSliderAdditions : NSObject {
@public
    NSColor * _trackFillColor;
}
@end

@implementation _NSSliderAdditions

- (void)dealloc
{
    [_trackFillColor release];
    [super dealloc];
}

@end

static _NSSliderAdditions *_NSSliderAdditionsOf(NSSlider *object)
{
    static char key;
    _NSSliderAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSSliderAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _trackFillColor (_NSSliderAdditionsOf(self)->_trackFillColor)

@implementation NSSlider (Additions)

- (void) setTrackFillColor: (NSColor *) color {
    if (_trackFillColor != color) {
        [_trackFillColor release];
        _trackFillColor = [color copy];
        [self setNeedsDisplay: YES];
    }
}

- (NSColor *) trackFillColor {
    return _trackFillColor;
}

@end
