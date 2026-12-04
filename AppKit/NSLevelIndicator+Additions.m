// NSLevelIndicator API that applications such as Xcode use.

#import <AppKit/NSColor.h>
#import <AppKit/NSImage.h>
#import <AppKit/NSLevelIndicator.h>
#import <AppKit/NSLevelIndicatorCell.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSLevelIndicatorAdditions : NSObject {
@public
    NSColor * _warningFillColor;
}
@end

@implementation _NSLevelIndicatorAdditions

- (void)dealloc
{
    [_warningFillColor release];
    [super dealloc];
}

@end

static _NSLevelIndicatorAdditions *_NSLevelIndicatorAdditionsOf(NSLevelIndicator *object)
{
    static char key;
    _NSLevelIndicatorAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSLevelIndicatorAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _warningFillColor (_NSLevelIndicatorAdditionsOf(self)->_warningFillColor)

@implementation NSLevelIndicator (Additions)

- (void) setWarningFillColor: (NSColor *) color {
    color = [color copy];
    [_warningFillColor release];
    _warningFillColor = color;
    [self setNeedsDisplay: YES];
}

- (NSColor *) warningFillColor {
    // Null-resettable: the default is the system yellow used for warnings.
    return _warningFillColor != nil ? _warningFillColor
                                    : [NSColor yellowColor];
}

@end
