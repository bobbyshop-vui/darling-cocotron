// NSTouch API that applications such as Xcode use.

#import <AppKit/NSTouch.h>
#import <AppKit/NSView.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSTouchAdditions : NSObject {
@public
    NSTouchType _type;
    BOOL _resting;
    id _device;
    NSPoint _locationInWindow;
    NSPoint _previousLocationInWindow;
}
@end

@implementation _NSTouchAdditions

- (void)dealloc
{
    [_device release];
    [super dealloc];
}

@end

static _NSTouchAdditions *_NSTouchAdditionsOf(NSTouch *object)
{
    static char key;
    _NSTouchAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSTouchAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _type (_NSTouchAdditionsOf(self)->_type)
#define _resting (_NSTouchAdditionsOf(self)->_resting)
#define _device (_NSTouchAdditionsOf(self)->_device)
#define _locationInWindow (_NSTouchAdditionsOf(self)->_locationInWindow)
#define _previousLocationInWindow (_NSTouchAdditionsOf(self)->_previousLocationInWindow)

@implementation NSTouch (Additions)

- (instancetype)initWithIdentity:(id)identity
                           phase:(NSTouchPhase)phase
              normalizedPosition:(NSPoint)normalizedPosition
                         resting:(BOOL)resting
                          device:(id)device
                      deviceSize:(NSSize)deviceSize
                            type:(NSTouchType)type
                  locationInView:(NSPoint)locationInWindow
          previousLocationInView:(NSPoint)previousLocationInWindow
                            view:(NSView *)view {
    if ((self = [super init])) {
        /* Every touch needs a usable identity: it is used as a dictionary key. */
        _identity = identity != nil ? [identity retain] : [[NSObject alloc] init];
        _phase = phase;
        _normalizedPosition = normalizedPosition;
        _resting = resting;
        _device = [device retain];
        _deviceSize = deviceSize;
        _type = type;
        _locationInWindow = locationInWindow;
        _previousLocationInWindow = previousLocationInWindow;
        _view = [view retain];
    }
    return self;
}

@end
