// NSTextContainer API that applications such as Xcode use.

#import <AppKit/NSLayoutManager.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSTextContainer.h>
#import <AppKit/NSTextStorage.h>
#import <AppKit/NSTextView.h>
#import <Foundation/NSKeyedArchiver.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSTextContainerAdditions : NSObject {
@public
    NSUInteger _lineBreakModeValue;
}
@end

@implementation _NSTextContainerAdditions
@end

static _NSTextContainerAdditions *_NSTextContainerAdditionsOf(NSTextContainer *object)
{
    static char key;
    _NSTextContainerAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSTextContainerAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _lineBreakModeValue (_NSTextContainerAdditionsOf(self)->_lineBreakModeValue)

@implementation NSTextContainer (Additions)

- (NSUInteger) lineBreakMode {
    // Zero is NSLineBreakByWordWrapping, the SDK default
    return _lineBreakModeValue;
}

- (void) setLineBreakMode: (NSUInteger) lineBreakMode {
    _lineBreakModeValue = lineBreakMode;
}

@end
