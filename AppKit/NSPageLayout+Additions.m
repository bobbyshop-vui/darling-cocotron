// NSPageLayout API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSDisplay.h>
#import <AppKit/NSPageLayout.h>
#import <AppKit/NSPrintInfo.h>
#import <AppKit/NSView.h>
#import <AppKit/NSViewController.h>
#import <AppKit/NSWindow.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSPageLayoutAdditions : NSObject {
@public
    NSMutableArray * _accessoryControllers;
    NSPrintInfo * _printInfo;
}
@end

@implementation _NSPageLayoutAdditions

- (void)dealloc
{
    [_accessoryControllers release];
    [_printInfo release];
    [super dealloc];
}

@end

static _NSPageLayoutAdditions *_NSPageLayoutAdditionsOf(NSPageLayout *object)
{
    static char key;
    _NSPageLayoutAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSPageLayoutAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _accessoryControllers (_NSPageLayoutAdditionsOf(self)->_accessoryControllers)
#define _printInfo (_NSPageLayoutAdditionsOf(self)->_printInfo)

@implementation NSPageLayout (Additions)

- (NSView *) accessoryView {
    return [[_accessoryControllers firstObject] view];
}

- (void) addAccessoryController: (NSViewController *) accessoryController {
    if (accessoryController == nil)
        return;
    if (_accessoryControllers == nil)
        _accessoryControllers = [[NSMutableArray alloc] init];
    [_accessoryControllers addObject: accessoryController];
}

- (NSPrintInfo *) printInfo {
    return _printInfo;
}

- (void) setAccessoryView: (NSView *) accessoryView {
    // Replaces all accessory controllers added so far.
    [_accessoryControllers removeAllObjects];
    if (accessoryView == nil)
        return;
    NSViewController *controller =
            [[[NSViewController alloc] initWithNibName: nil bundle: nil]
                    autorelease];
    [controller setView: accessoryView];
    [self addAccessoryController: controller];
}

@end
