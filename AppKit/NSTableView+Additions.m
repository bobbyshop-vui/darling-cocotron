// NSTableView API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSImageView.h>
#import <AppKit/NSTableCellView.h>
#import <AppKit/NSTableColumn.h>
#import <AppKit/NSTableRowView.h>
#import <AppKit/NSText.h>
#import <AppKit/NSTextField.h>
#import <AppKit/NSWindow.h>
#import <objc/runtime.h>
#import "NSKeyValueBinding/NSKVOBinder.h"
#import "NSKeyValueBinding/NSMultipleValueBinder.h"
#import <AppKit/AppKit.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSTableCornerView.h>
#import <Foundation/NSKeyedArchiver.h>
#import <Foundation/NSUserDefaults.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSTableViewAdditions : NSObject {
@public
    NSInteger _updateCount;
    BOOL _updatesNeedReload;
}
@end

@implementation _NSTableViewAdditions
@end

static _NSTableViewAdditions *_NSTableViewAdditionsOf(NSTableView *object)
{
    static char key;
    _NSTableViewAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSTableViewAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _updateCount (_NSTableViewAdditionsOf(self)->_updateCount)
#define _updatesNeedReload (_NSTableViewAdditionsOf(self)->_updatesNeedReload)

static const char NSTableViewRowsKey;

@implementation NSTableView (Additions)

- (NSDictionary *) registeredNibsByIdentifier {
    if ([_registeredNibs count] == 0)
        return nil;
    return [[_registeredNibs copy] autorelease];
}

@end
