// NSPrintPanel API that applications such as Xcode use.

#import <AppKit/NSDisplay.h>
#import <AppKit/NSPanel.h>
#import <AppKit/NSPrintInfo.h>
#import <AppKit/NSPrintOperation.h>
#import <AppKit/NSPrintPanel.h>
#import <AppKit/NSViewController.h>
#import <AppKit/NSView.h>
#import <Foundation/NSDictionary.h>
#import <Foundation/NSArray.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSPrintPanelAdditions : NSObject {
@public
    NSView * _accessoryView;
    NSString * _defaultButtonTitle;
}
@end

@implementation _NSPrintPanelAdditions

- (void)dealloc
{
    [_accessoryView release];
    [_defaultButtonTitle release];
    [super dealloc];
}

@end

static _NSPrintPanelAdditions *_NSPrintPanelAdditionsOf(NSPrintPanel *object)
{
    static char key;
    _NSPrintPanelAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSPrintPanelAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _accessoryView (_NSPrintPanelAdditionsOf(self)->_accessoryView)
#define _defaultButtonTitle (_NSPrintPanelAdditionsOf(self)->_defaultButtonTitle)

@implementation NSPrintPanel (Additions)

- (NSView *) accessoryView {
    if (_accessoryView != nil)
        return _accessoryView;
    return [[_accessoryControllers firstObject] view];
}

- (NSString *) defaultButtonTitle {
    return _defaultButtonTitle;
}

- (void) setAccessoryView: (NSView *) view {
    view = [view retain];
    [_accessoryView release];
    _accessoryView = view;
}

- (void) setDefaultButtonTitle: (NSString *) title {
    title = [title copy];
    [_defaultButtonTitle release];
    _defaultButtonTitle = title;
}

@end
