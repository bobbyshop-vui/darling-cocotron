// NSSplitViewItem API that applications such as Xcode use.

#import <AppKit/NSSplitViewItem.h>
#import <AppKit/NSView.h>
#import <AppKit/NSViewController.h>
#import <AppKit/NSApplication.h>
#import <AppKit/NSEvent.h>
#import <AppKit/NSFontCollection.h>
#import <AppKit/NSLayoutConstraint.h>
#import <AppKit/NSMovie.h>
#import <AppKit/NSPrinter.h>
#import <AppKit/NSSlider.h>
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

@implementation NSSplitViewItem (Additions)

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:[self viewController]
                 forKey:@"NSSplitViewItemViewController"];
    [coder encodeInteger:[self behavior] forKey:@"NSSplitViewItemBehavior"];
    [coder encodeBool:[self canCollapse]
               forKey:@"NSSplitViewItemCanCollapse"];
    [coder encodeBool:[self isCollapsed]
               forKey:@"NSSplitViewItemCollapsed"];
    [coder encodeDouble:[self holdingPriority]
                 forKey:@"NSSplitViewItemHoldingPriority"];
    [coder encodeBool:[self isSpringLoaded]
               forKey:@"NSSplitViewItemSpringLoaded"];
}

@end
