// NSInputManager API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSInputManager.h>
#import <AppKit/NSWindow.h>
#import <Foundation/NSArray.h>
#import <Foundation/NSAttributedString.h>
#import <AppKit/NSImage.h>
#import <Foundation/NSString.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSInputManagerAdditions : NSObject {
@public
    NSImage * _image;
    NSString * _language;
    id _server;
}
@end

@implementation _NSInputManagerAdditions

- (void)dealloc
{
    [_image release];
    [_language release];
    [_server release];
    [super dealloc];
}

@end

static _NSInputManagerAdditions *_NSInputManagerAdditionsOf(NSInputManager *object)
{
    static char key;
    _NSInputManagerAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSInputManagerAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _image (_NSInputManagerAdditionsOf(self)->_image)
#define _language (_NSInputManagerAdditionsOf(self)->_language)
#define _server (_NSInputManagerAdditionsOf(self)->_server)

static id NSInputManagerXcodeFirstResponder(void) {
    NSWindow *window = [[NSApplication sharedApplication] keyWindow];
    return [window firstResponder];
}

@implementation NSInputManager (Additions)

- (NSAttributedString *) attributedSubstringFromRange: (NSRange) range {
    id client = NSInputManagerXcodeFirstResponder();
    if ([client respondsToSelector: @selector(attributedSubstringFromRange:)])
        return [client attributedSubstringFromRange: range];
    return nil;
}

- (NSUInteger) characterIndexForPoint: (NSPoint) point {
    id client = NSInputManagerXcodeFirstResponder();
    if ([client respondsToSelector: @selector(characterIndexForPoint:)])
        return [client characterIndexForPoint: point];
    return NSNotFound;
}

- (void) doCommandBySelector: (SEL) selector {
    id client = NSInputManagerXcodeFirstResponder();
    if ([client respondsToSelector: @selector(doCommandBySelector:)])
        [client doCommandBySelector: selector];
}

- (BOOL) hasMarkedText {
    id client = NSInputManagerXcodeFirstResponder();
    if ([client respondsToSelector: @selector(hasMarkedText)])
        return [client hasMarkedText];
    return NO;
}

- (NSImage *) image {
    return _image;
}

- (void) insertText: (id) string {
    id client = NSInputManagerXcodeFirstResponder();
    if ([client respondsToSelector: @selector(insertText:)])
        [client insertText: string];
}

- (NSString *) language {
    return _language;
}

- (NSRange) markedRange {
    id client = NSInputManagerXcodeFirstResponder();
    if (![self hasMarkedText] ||
        ![client respondsToSelector: @selector(markedRange)])
        return NSMakeRange(NSNotFound, 0);
    return [client markedRange];
}

- (NSRange) selectedRange {
    id client = NSInputManagerXcodeFirstResponder();
    if ([client respondsToSelector: @selector(selectedRange)])
        return [client selectedRange];
    return NSMakeRange(NSNotFound, 0);
}

- (id) server {
    return _server;
}

- (void) unmarkText {
    id client = NSInputManagerXcodeFirstResponder();
    if ([client respondsToSelector: @selector(unmarkText)])
        [client unmarkText];
}

- (NSArray *) validAttributesForMarkedText {
    id client = NSInputManagerXcodeFirstResponder();
    if ([client respondsToSelector: @selector(validAttributesForMarkedText)])
        return [client validAttributesForMarkedText];
    return [NSArray array];
}

@end
