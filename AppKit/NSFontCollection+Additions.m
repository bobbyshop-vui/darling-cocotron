// NSFontCollection API that applications such as Xcode use.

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

static char XcodeFontCollectionQueryDescriptorsKey;

static void XcodeSetFontCollectionQueryDescriptors(NSFontCollection *collection,
                                                   id descriptors)
{
    objc_setAssociatedObject(collection, &XcodeFontCollectionQueryDescriptorsKey,
                             descriptors, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

@implementation NSFontCollection (Additions)

- (id)copyWithZone:(NSZone *)zone
{
    NSFontCollection *copy = [[[self class] allocWithZone:zone] init];
    id descriptors = objc_getAssociatedObject(
            self, &XcodeFontCollectionQueryDescriptorsKey);
    id descriptorCopy = [descriptors copy];
    XcodeSetFontCollectionQueryDescriptors(copy, descriptorCopy);
    [descriptorCopy release];
    return copy;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:objc_getAssociatedObject(
                                self, &XcodeFontCollectionQueryDescriptorsKey)
                 forKey:@"NSFontCollectionQueryDescriptors"];
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super init];
    if (self != nil) {
        NSArray *descriptors = [coder decodeObjectForKey:@"NSFontCollectionQueryDescriptors"];
        id descriptorCopy = [descriptors copy];
        XcodeSetFontCollectionQueryDescriptors(self, descriptorCopy);
        [descriptorCopy release];
    }
    return self;
}

- (id)mutableCopyWithZone:(NSZone *)zone
{
    Class mutableClass = NSClassFromString(@"NSMutableFontCollection");
    if (mutableClass == Nil)
        mutableClass = [self class];

    NSFontCollection *copy = [[mutableClass allocWithZone:zone] init];
    id descriptors = objc_getAssociatedObject(
            self, &XcodeFontCollectionQueryDescriptorsKey);
    id descriptorCopy = [descriptors mutableCopy];
    XcodeSetFontCollectionQueryDescriptors(copy, descriptorCopy);
    [descriptorCopy release];
    return copy;
}

@end
