// NSSplitViewController API that applications such as Xcode use.

#import <AppKit/NSSplitViewController.h>
#import <AppKit/NSSplitView.h>
#import <AppKit/NSSplitViewItem.h>
#import <AppKit/NSView.h>
#import <objc/runtime.h>

@protocol NSValidatedUserInterfaceItem;

@implementation NSSplitViewController (Additions)

- (BOOL) validateUserInterfaceItem: (id<NSValidatedUserInterfaceItem>) item {
    if ([item action] == @selector(toggleSidebar:)) {
        for (NSSplitViewItem *splitItem in _splitViewItems) {
            if ([splitItem behavior] == NSSplitViewItemBehaviorSidebar &&
                [splitItem canCollapse]) {
                return YES;
            }
        }
        return NO;
    }
    return [super respondsToSelector: [item action]];
}

@end
