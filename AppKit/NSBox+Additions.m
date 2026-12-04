// NSBox API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSAttributedString.h>
#import <AppKit/NSBezierPath.h>
#import <AppKit/NSBox.h>
#import <AppKit/NSCell.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSFont.h>
#import <AppKit/NSGraphics.h>
#import <AppKit/NSGraphicsStyle.h>
#import <AppKit/NSParagraphStyle.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSStringDrawer.h>
#import <AppKit/NSStringDrawing.h>
#import <AppKit/NSTextFieldCell.h>
#import <Foundation/NSKeyedArchiver.h>
#import <objc/runtime.h>

@implementation NSBox (Additions)

- (NSRect) _contentRect {
    NSRect result;
    CGFloat border = 0;

    if (_boxType == NSBoxCustom) {
        result = [self bounds];
        if (_borderType != NSNoBorder)
            border = [self borderWidth];
    } else {
        result = [self borderRect];
        switch (_borderType) {
        case NSNoBorder:
            break;
        case NSLineBorder:
            border = 1;
            break;
        case NSBezelBorder:
        case NSGrooveBorder:
            border = 2;
            break;
        }
    }
    result = NSInsetRect(result, border + _contentViewMargins.width,
                         border + _contentViewMargins.height);
    if (result.size.width < 0)
        result.size.width = 0;
    if (result.size.height < 0)
        result.size.height = 0;
    return result;
}

@end
