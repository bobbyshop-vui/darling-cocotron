// NSButton API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSButton.h>
#import <AppKit/NSButtonCell.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSController.h>
#import <AppKit/NSFont.h>
#import <AppKit/NSFontManager.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSWindow.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSButtonAdditions : NSObject {
@public
    BOOL _springLoaded;
    NSInteger _maxAcceleratorLevel;
}
@end

@implementation _NSButtonAdditions
@end

static _NSButtonAdditions *_NSButtonAdditionsOf(NSButton *object)
{
    static char key;
    _NSButtonAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSButtonAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _springLoaded (_NSButtonAdditionsOf(self)->_springLoaded)
#define _maxAcceleratorLevel (_NSButtonAdditionsOf(self)->_maxAcceleratorLevel)

@implementation NSButton (Additions)

- (BOOL) isSpringLoaded {
    return _springLoaded;
}

- (NSInteger) maxAcceleratorLevel {
    return _maxAcceleratorLevel;
}

- (void) setMaxAcceleratorLevel: (NSInteger) value {
    if (value < 1)
        value = 1;
    if (value > 5)
        value = 5;
    _maxAcceleratorLevel = value;
}

- (void) setSpringLoaded: (BOOL) value {
    _springLoaded = value;
}

@end
