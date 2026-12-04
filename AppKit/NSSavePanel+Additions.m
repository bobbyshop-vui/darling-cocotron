// NSSavePanel API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSDisplay.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSButton.h>
#import <AppKit/NSOutlineView.h>
#import <AppKit/NSSavePanel.h>
#import <AppKit/NSView.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSSavePanelAdditions : NSObject {
@public
    id _browser;
    BOOL _usesModalCompletionHandler;
    BOOL _expanded;
}
@end

@implementation _NSSavePanelAdditions

- (void)dealloc
{
    [_browser release];
    [super dealloc];
}

@end

static _NSSavePanelAdditions *_NSSavePanelAdditionsOf(NSSavePanel *object)
{
    static char key;
    _NSSavePanelAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSSavePanelAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _browser (_NSSavePanelAdditionsOf(self)->_browser)
#define _usesModalCompletionHandler (_NSSavePanelAdditionsOf(self)->_usesModalCompletionHandler)
#define _expanded (_NSSavePanelAdditionsOf(self)->_expanded)

@implementation NSSavePanel (Additions)

- (BOOL) isExpanded {
    return _expanded;
}

- (void) setExpanded: (BOOL) flag {
    _expanded = flag;
}

@end
