// NSPrintInfo API that applications such as Xcode use.

#import <AppKit/NSPrintInfo.h>
#import <ApplicationServices/ApplicationServices.h>
#import <Foundation/NSDictionary.h>
#import <Foundation/NSString.h>
#import <Foundation/NSThread.h>
#import <Foundation/NSValue.h>
#import <objc/runtime.h>

@implementation NSPrintInfo (Additions)

- (void) encodeWithCoder: (NSCoder *) coder {
    if ([coder allowsKeyedCoding])
        [coder encodeObject: _attributes forKey: @"NSAttributes"];
}

- initWithCoder: (NSCoder *) coder {
    NSDictionary *dictionary = nil;

    if ([coder allowsKeyedCoding])
        dictionary = [coder decodeObjectForKey: @"NSAttributes"];
    if (dictionary == nil)
        return [self init];
    return [self initWithDictionary: dictionary];
}

@end
