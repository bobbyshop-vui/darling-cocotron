// NSLayoutManager API that applications such as Xcode use.

#import <AppKit/NSBezierPath.h>
#import <AppKit/NSGlyphGenerator.h>
#import <AppKit/NSGraphicsContextFunctions.h>
#import <AppKit/NSImage.h>
#import <AppKit/NSLayoutManager.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSTextAttachment.h>
#import <AppKit/NSTextContainer.h>
#import <AppKit/NSTextStorage.h>
#import <AppKit/NSTextView.h>
#import <AppKit/NSTypesetter.h>
#import <AppKit/NSWindow.h>
#import <AppKit/NSAttributedString.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSGraphics.h>
#import <AppKit/NSParagraphStyle.h>
#import <AppKit/NSStringDrawing.h>
#import <ApplicationServices/ApplicationServices.h>
#import <Foundation/NSKeyedArchiver.h>
#import <Foundation/NSRaiseException.h>
#import <Foundation/NSRangeEntries.h>
#import "NSRulerMarker+NSTextExtensions.h"
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSLayoutManagerAdditions : NSObject {
@public
    NSInteger _lmTypesetterBehavior;
    BOOL _lmTypesetterBehaviorSet;
}
@end

@implementation _NSLayoutManagerAdditions
@end

static _NSLayoutManagerAdditions *_NSLayoutManagerAdditionsOf(NSLayoutManager *object)
{
    static char key;
    _NSLayoutManagerAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSLayoutManagerAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _lmTypesetterBehavior (_NSLayoutManagerAdditionsOf(self)->_lmTypesetterBehavior)
#define _lmTypesetterBehaviorSet (_NSLayoutManagerAdditionsOf(self)->_lmTypesetterBehaviorSet)

@implementation NSLayoutManager (Additions)

- (void) setTypesetterBehavior: (NSInteger) behavior {
    _lmTypesetterBehavior = behavior;
    _lmTypesetterBehaviorSet = YES;
}

- (NSInteger) typesetterBehavior {
    // NSTypesetterLatestBehavior is -1 in the SDK
    return _lmTypesetterBehaviorSet ? _lmTypesetterBehavior : -1;
}

@end
