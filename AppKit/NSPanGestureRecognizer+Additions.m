// NSPanGestureRecognizer API that applications such as Xcode use.

#import <AppKit/NSPanGestureRecognizer.h>
#import <AppKit/NSEvent.h>
#import <AppKit/NSView.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSPanGestureRecognizerAdditions : NSObject {
@public
    NSPoint _translation;
}
@end

@implementation _NSPanGestureRecognizerAdditions
@end

static _NSPanGestureRecognizerAdditions *_NSPanGestureRecognizerAdditionsOf(NSPanGestureRecognizer *object)
{
    static char key;
    _NSPanGestureRecognizerAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSPanGestureRecognizerAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _translation (_NSPanGestureRecognizerAdditionsOf(self)->_translation)

@implementation NSPanGestureRecognizer (Additions)

- (void) encodeWithCoder: (NSCoder *) coder
{
    [super encodeWithCoder: coder];
    if ([coder allowsKeyedCoding])
        [coder encodeInteger: _numberOfTouchesRequired forKey: @"NSPanGestureRecognizerNumberOfTouchesRequired"];
}

@end
