// NSTextStorage API that applications such as Xcode use.

#import <AppKit/NSAttributedString.h>
#import <AppKit/NSLayoutManager.h>
#import <AppKit/NSTextStorage.h>
#import <Foundation/NSKeyedArchiver.h>
#import <objc/runtime.h>

@implementation NSTextStorage (Additions)

- (BOOL) fixesAttributesLazily {
    // Attributes are always fixed eagerly in -processEditing
    return NO;
}

@end
