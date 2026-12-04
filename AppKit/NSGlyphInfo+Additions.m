// NSGlyphInfo API that applications such as Xcode use.

#import <AppKit/NSBezierPath.h>
#import <AppKit/NSBitmapImageRep.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSColorList.h>
#import <AppKit/NSColorSpace.h>
#import <AppKit/NSFont.h>
#import <AppKit/NSFontDescriptor.h>
#import <AppKit/NSGlyphInfo.h>
#import <AppKit/NSGradient.h>
#import <AppKit/NSImage.h>
#import <AppKit/NSParagraphStyle.h>
#import <AppKit/NSShadow.h>
#import <AppKit/NSSound.h>
#import <AppKit/NSTextStorage.h>
#import <AppKit/NSTextTab.h>
#import <Foundation/NSAffineTransform.h>
#import <Foundation/NSCharacterSet.h>
#import <Foundation/NSCoder.h>
#import <Foundation/NSDictionary.h>
#import <Foundation/NSException.h>
#import <Foundation/NSFileWrapper.h>
#import <Foundation/NSNumber.h>
#import <Foundation/NSString.h>
#import <Foundation/NSSet.h>
#import <objc/runtime.h>

@implementation NSGlyphInfo (Additions)

+ (BOOL) supportsSecureCoding {
    return YES;
}

- (void) encodeWithCoder: (NSCoder *) coder {
    if (![coder allowsKeyedCoding]) {
        [NSException raise: NSInvalidArgumentException
                    format: @"%@ requires a keyed coder", [self class]];
        return;
    }

    [coder encodeInt64: (int64_t) [self characterIdentifier]
                forKey: @"NSGlyphInfoCharacterIdentifier"];
    [coder encodeInteger: (NSInteger) [self characterCollection]
                  forKey: @"NSGlyphInfoCharacterCollection"];
    [coder encodeObject: [self glyphName] forKey: @"NSGlyphInfoGlyphName"];
}

- (id) initWithCoder: (NSCoder *) coder {
    if (![coder allowsKeyedCoding]) {
        [NSException raise: NSInvalidArgumentException
                    format: @"%@ requires a keyed coder", [self class]];
        return nil;
    }

    NSUInteger identifier = (NSUInteger) [coder decodeInt64ForKey: @"NSGlyphInfoCharacterIdentifier"];
    NSCharacterCollection collection =
            (NSCharacterCollection) [coder decodeIntegerForKey: @"NSGlyphInfoCharacterCollection"];
    NSString *glyphName = [coder decodeObjectOfClass: [NSString class]
                                               forKey: @"NSGlyphInfoGlyphName"];
    self = [super init];
    if (self != nil) {
        _identifier = identifier;
        _collection = collection;
        _glyphName = [glyphName copy];
    }
    return self;
}

@end
