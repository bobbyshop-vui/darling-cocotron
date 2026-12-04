#import <AppKit/NSToolbarItem.h>
#import <objc/runtime.h>

@implementation NSToolbarItem (Additions)

static char NSToolbarItemWantsToBeCenteredKey;

// Recorded only: the toolbar does not center items.
- (BOOL) wantsToBeCentered {
    return [objc_getAssociatedObject(self, &NSToolbarItemWantsToBeCenteredKey) boolValue];
}

- (void) setWantsToBeCentered: (BOOL) value {
    objc_setAssociatedObject(self, &NSToolbarItemWantsToBeCenteredKey,
                             value ? @YES : nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

@end
