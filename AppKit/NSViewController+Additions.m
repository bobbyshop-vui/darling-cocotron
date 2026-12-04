// NSViewController API that applications such as Xcode use.

#import <AppKit/NSNib.h>
#import <AppKit/NSNibLoading.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSViewController.h>
#import <AppKit/NSWindow.h>
#import <AppKit/NSView.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSViewControllerAdditions : NSObject {
@public
    NSViewController * _vcxParentViewController;
    NSViewController * _vcxPresentingViewController;
    NSMutableArray * _vcxPresentedViewControllers;
}
@end

@implementation _NSViewControllerAdditions

- (void)dealloc
{
    [_vcxParentViewController release];
    [_vcxPresentingViewController release];
    [_vcxPresentedViewControllers release];
    [super dealloc];
}

@end

static _NSViewControllerAdditions *_NSViewControllerAdditionsOf(NSViewController *object)
{
    static char key;
    _NSViewControllerAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSViewControllerAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _vcxParentViewController (_NSViewControllerAdditionsOf(self)->_vcxParentViewController)
#define _vcxPresentingViewController (_NSViewControllerAdditionsOf(self)->_vcxPresentingViewController)
#define _vcxPresentedViewControllers (_NSViewControllerAdditionsOf(self)->_vcxPresentedViewControllers)

@implementation NSViewController (Additions)

- (IBAction) dismissController: (id) sender {
    if (_vcxPresentingViewController != nil)
        [_vcxPresentingViewController dismissViewController: self];
}

- (void) presentViewController: (NSViewController *) viewController
        asPopoverRelativeToRect: (NSRect) positioningRect
                         ofView: (NSView *) positioningView
                  preferredEdge: (NSRectEdge) preferredEdge
                       behavior: (NSInteger) behavior {
    id popover = [[[NSClassFromString(@"NSPopover") alloc] init] autorelease];

    [popover setContentViewController: viewController];
    [popover setBehavior: behavior];
    [self _vcxRecordPresented: viewController object: popover];
    [viewController viewWillAppear];
    [popover showRelativeToRect: positioningRect
                         ofView: positioningView
                  preferredEdge: preferredEdge];
    [viewController viewDidAppear];
}

- (void) presentViewControllerAsSheet: (NSViewController *) viewController {
    NSWindow *parentWindow = [[self view] window];
    NSView *content = [viewController view];
    NSRect frame = NSMakeRect(0, 0, NSWidth([content frame]), NSHeight([content frame]));
    NSWindow *sheet = [[[NSWindow alloc]
            initWithContentRect: frame
                      styleMask: NSTitledWindowMask
                        backing: NSBackingStoreBuffered
                          defer: YES] autorelease];

    [sheet setReleasedWhenClosed: NO];
    [sheet setContentView: content];
    [self _vcxRecordPresented: viewController object: sheet];
    [viewController viewWillAppear];
    if (parentWindow != nil)
        [parentWindow beginSheet: sheet completionHandler: nil];
    [viewController viewDidAppear];
}

- (NSArray *) presentedViewControllers {
    return [_vcxPresentedViewControllers count] > 0
                   ? [NSArray arrayWithArray: _vcxPresentedViewControllers]
                   : nil;
}

- (NSViewController *) presentingViewController {
    return _vcxPresentingViewController;
}

@end
