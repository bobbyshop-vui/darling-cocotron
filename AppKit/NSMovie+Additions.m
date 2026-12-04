// NSMovie API that applications such as Xcode use.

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

@implementation NSMovie (Additions)

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:[self URL] forKey:@"NSMovieURL"];
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    return [self initWithURL:[coder decodeObjectForKey:@"NSMovieURL"]
                 byReference:YES];
}

@end
