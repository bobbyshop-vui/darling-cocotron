// The layer that a view made for itself knows the view, to tell it about new sublayers.

#import <AppKit/NSView.h>
#import <QuartzCore/CALayer.h>
#import <objc/runtime.h>

@interface NSView (NSViewOwner)
- (void) _layerSublayersDidChange;
@end

@implementation CALayer (NSViewOwner)

static char owningViewKey, hostedKey;

// (not retained: the view clears it when it goes away)
- (void) _setOwningView: (NSView *) view {
    objc_setAssociatedObject(self, &owningViewKey, view, OBJC_ASSOCIATION_ASSIGN);
}

// Whether the application gave the view this layer (-[NSView setLayer:]).
- (void) _setHostedByView: (BOOL) value {
    objc_setAssociatedObject(self, &hostedKey, value ? @YES : nil, OBJC_ASSOCIATION_RETAIN);
}

- (BOOL) _isHostedByView {
    return objc_getAssociatedObject(self, &hostedKey) != nil;
}

// AppKit's name for the view that a layer belongs to.
- (id) NS_view {
    return objc_getAssociatedObject(self, &owningViewKey);
}

// Sent by -[CALayer setSublayers:].
- (void) _viewSublayersDidChange {
    [[self NS_view] _layerSublayersDidChange];
}

@end
