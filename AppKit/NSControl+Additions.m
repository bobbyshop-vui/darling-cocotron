// NSControl API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSCell.h>
#import <AppKit/NSClipView.h>
#import <AppKit/NSControl.h>
#import <AppKit/NSControlAuxiliary.h>
#import <AppKit/NSEvent.h>
#import <AppKit/NSFont.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSTextStorage.h>
#import <AppKit/NSTextView.h>
#import <AppKit/NSWindow.h>
#import <Foundation/NSKeyedArchiver.h>
#import <AppKit/NSKeyValueBinding.h>
#import <objc/runtime.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSControlAdditions : NSObject {
@public
    BOOL _ignoresMultiClick;
}
@end

@implementation _NSControlAdditions
@end

static _NSControlAdditions *_NSControlAdditionsOf(NSControl *object)
{
    static char key;
    _NSControlAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSControlAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _ignoresMultiClick (_NSControlAdditionsOf(self)->_ignoresMultiClick)

@implementation NSControl (Additions)

- (void) endEditing: (NSText *) editor {
    [_cell endEditing: editor];
    if (editor != nil && editor == _currentEditor)
        [self abortEditing];
}

- (BOOL) ignoresMultiClick {
    return _ignoresMultiClick;
}

- (void) setIgnoresMultiClick: (BOOL) flag {
    _ignoresMultiClick = flag;
}

@end
