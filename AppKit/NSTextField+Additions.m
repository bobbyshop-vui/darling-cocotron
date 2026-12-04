// NSTextField API that applications such as Xcode use.

#import "NSKeyValueBinding/NSObject+BindingSupport.h"
#import "NSKeyValueBinding/NSTextFieldBinder.h"
#import <AppKit/NSApplication.h>
#import <AppKit/NSCursor.h>
#import <AppKit/NSDragging.h>
#import <AppKit/NSPasteboard.h>
#import <AppKit/NSTextField.h>
#import <AppKit/NSTextFieldCell.h>
#import <AppKit/NSTextStorage.h>
#import <AppKit/NSTextView.h>
#import <AppKit/NSWindow.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSTextFieldAdditions : NSObject {
@public
    BOOL _darlingAllowsCharacterPicker;
}
@end

@implementation _NSTextFieldAdditions
@end

static _NSTextFieldAdditions *_NSTextFieldAdditionsOf(NSTextField *object)
{
    static char key;
    _NSTextFieldAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSTextFieldAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _darlingAllowsCharacterPicker (_NSTextFieldAdditionsOf(self)->_darlingAllowsCharacterPicker)

@implementation NSTextField (Additions)

- (BOOL) allowsCharacterPickerTouchBarItem {
    return _darlingAllowsCharacterPicker;
}

- (BOOL) importsGraphics {
    return [_cell importsGraphics];
}

- (void) setAllowsCharacterPickerTouchBarItem: (BOOL) flag {
    _darlingAllowsCharacterPicker = flag;
}

- (void) setImportsGraphics: (BOOL) flag {
    [_cell setImportsGraphics: flag];
}

@end
