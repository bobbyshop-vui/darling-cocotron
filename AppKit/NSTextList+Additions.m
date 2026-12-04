// NSTextList API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSEvent.h>
#import <AppKit/NSFontCollection.h>
#import <AppKit/NSLayoutConstraint.h>
#import <AppKit/NSMovie.h>
#import <AppKit/NSPrinter.h>
#import <AppKit/NSSlider.h>
#import <AppKit/NSSplitViewItem.h>
#import <AppKit/NSTextAttachment.h>
#import <AppKit/NSTextBlock.h>
#import <AppKit/NSTextList.h>
#import <AppKit/NSTrackingArea.h>
#import <Foundation/NSData.h>
#import <Foundation/NSCoder.h>
#import <Foundation/NSGeometry.h>
#import <Foundation/NSValue.h>
#import <objc/runtime.h>
#import <string.h>
#import <objc/runtime.h>

@implementation NSTextList (Additions)

- (id)copyWithZone:(NSZone *)zone
{
    return [[[self class] allocWithZone:zone]
            initWithMarkerFormat:[self markerFormat]
                          options:[self listOptions]];
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:[self markerFormat] forKey:@"NSTextListMarkerFormat"];
    [coder encodeInteger:[self listOptions] forKey:@"NSTextListOptions"];
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    return [self initWithMarkerFormat:[coder decodeObjectForKey:@"NSTextListMarkerFormat"]
                              options:(unsigned)[coder decodeIntegerForKey:@"NSTextListOptions"]];
}

@end
