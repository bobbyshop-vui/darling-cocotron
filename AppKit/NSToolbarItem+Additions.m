#import <AppKit/NSToolbarItem.h>
#import <objc/runtime.h>

@implementation NSToolbarItem (Additions)

static char NSToolbarItemWantsToBeCenteredKey;

// Private API of macOS 10.14: the toolbar keeps the item in its middle.
- (BOOL) wantsToBeCentered {
    return [objc_getAssociatedObject(self, &NSToolbarItemWantsToBeCenteredKey) boolValue];
}

- (void) setWantsToBeCentered: (BOOL) value {
    objc_setAssociatedObject(self, &NSToolbarItemWantsToBeCenteredKey,
                             value ? @YES : nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

@end
