// NSSliderCell API that applications such as Xcode use.

#import "NSCoder+AppKit.h"
#import <AppKit/NSBezierPath.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSControl.h>
#import <AppKit/NSGradient.h>
#import <AppKit/NSGraphics.h>
#import <AppKit/NSGraphicsStyle.h>
#import <AppKit/NSMatrix.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSSliderCell.h>
#import <AppKit/NSWindow.h>
#import <Foundation/NSKeyedArchiver.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSSliderCellAdditions : NSObject {
@public
    NSColor * _titleColor;
    NSFont * _titleFont;
}
@end

@implementation _NSSliderCellAdditions

- (void)dealloc
{
    [_titleColor release];
    [_titleFont release];
    [super dealloc];
}

@end

static _NSSliderCellAdditions *_NSSliderCellAdditionsOf(NSSliderCell *object)
{
    static char key;
    _NSSliderCellAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSSliderCellAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _titleColor (_NSSliderCellAdditionsOf(self)->_titleColor)
#define _titleFont (_NSSliderCellAdditionsOf(self)->_titleFont)

@implementation NSSliderCell (Additions)

- (void) setTitleColor: (NSColor *) color {
    if (_titleColor != color) {
        [_titleColor release];
        _titleColor = [color retain];
    }
}

- (void) setTitleFont: (NSFont *) font {
    if (_titleFont != font) {
        [_titleFont release];
        _titleFont = [font retain];
    }
}

- (NSColor *) titleColor {
    return _titleColor;
}

- (NSFont *) titleFont {
    return _titleFont;
}

@end
