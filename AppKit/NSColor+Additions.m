#import <AppKit/NSColor.h>

@class CIColor;

@protocol NSColorCIColorComponents
- (CGFloat) red;
- (CGFloat) green;
- (CGFloat) blue;
- (CGFloat) alpha;
@end

@implementation NSColor (Additions)

+ (NSColor *) colorWithCIColor: (CIColor *) color {
    if (color == nil)
        return nil;

    id<NSColorCIColorComponents> ci = (id<NSColorCIColorComponents>) color;

    return [NSColor colorWithSRGBRed: [ci red]
                               green: [ci green]
                                blue: [ci blue]
                               alpha: [ci alpha]];
}

@end
