// NSPrinter API that applications such as Xcode use.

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

@implementation NSPrinter (Additions)

- (id)copyWithZone:(NSZone *)zone
{
    NSPrinter *copy = [[[self class] allocWithZone:zone] init];
    copy->_name = [_name copy];
    copy->_type = [_type copy];
    return copy;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:_name forKey:@"NSPrinterName"];
    [coder encodeObject:_type forKey:@"NSPrinterType"];
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super init];
    if (self != nil) {
        _name = [[coder decodeObjectForKey:@"NSPrinterName"] copy];
        _type = [[coder decodeObjectForKey:@"NSPrinterType"] copy];
    }
    return self;
}

@end
