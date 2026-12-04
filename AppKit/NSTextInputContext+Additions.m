// NSTextInputContext API that applications such as Xcode use.

#include <AppKit/NSTextInput.h>
#include <AppKit/NSTextInput_Internal.h>
#import <AppKit/NSEvent.h>
#import <AppKit/NSTextInputClient.h>
#import <AppKit/NSKeyboardBinding.h>
#import <AppKit/NSKeyboardBindingManager.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSTextInputContextAdditions : NSObject {
@public
    NSArray * _darlingAllowedInputSourceLocales;
}
@end

@implementation _NSTextInputContextAdditions

- (void)dealloc
{
    [_darlingAllowedInputSourceLocales release];
    [super dealloc];
}

@end

static _NSTextInputContextAdditions *_NSTextInputContextAdditionsOf(NSTextInputContext *object)
{
    static char key;
    _NSTextInputContextAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSTextInputContextAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _darlingAllowedInputSourceLocales (_NSTextInputContextAdditionsOf(self)->_darlingAllowedInputSourceLocales)

@implementation NSTextInputContext (Additions)

- (NSArray *) allowedInputSourceLocales {
    return _darlingAllowedInputSourceLocales;
}

- (void) setAllowedInputSourceLocales: (NSArray *) locales {
    locales = [locales copy];
    [_darlingAllowedInputSourceLocales release];
    _darlingAllowedInputSourceLocales = locales;
}

@end
