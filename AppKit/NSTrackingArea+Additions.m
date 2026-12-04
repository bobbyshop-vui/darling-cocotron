// NSTrackingArea API that applications such as Xcode use.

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

@implementation NSTrackingArea (Additions)

- (id)copyWithZone:(NSZone *)zone
{
    return [[[self class] allocWithZone:zone]
            initWithRect:[self rect]
                  options:[self options]
                    owner:[self owner]
                 userInfo:[self userInfo]];
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeRect:[self rect] forKey:@"NSTrackingAreaRect"];
    [coder encodeInteger:(NSInteger)[self options]
                  forKey:@"NSTrackingAreaOptions"];
    [coder encodeObject:[self owner] forKey:@"NSTrackingAreaOwner"];
    [coder encodeObject:[self userInfo] forKey:@"NSTrackingAreaUserInfo"];
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    return [self initWithRect:[coder decodeRectForKey:@"NSTrackingAreaRect"]
                      options:(NSTrackingAreaOptions)[coder decodeIntegerForKey:@"NSTrackingAreaOptions"]
                        owner:[coder decodeObjectForKey:@"NSTrackingAreaOwner"]
                     userInfo:[coder decodeObjectForKey:@"NSTrackingAreaUserInfo"]];
}

@end
