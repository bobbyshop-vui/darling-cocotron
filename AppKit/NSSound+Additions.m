// NSSound API that applications such as Xcode use.

#import <AppKit/NSPasteboard.h>
#import <AppKit/NSAttributedString.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSImage.h>
#import <AppKit/NSSound.h>
#import <Foundation/NSItemProvider.h>
#import <Foundation/NSString.h>
#import <Foundation/NSURL.h>
#import <AppKit/NSRaise.h>
#import <Foundation/NSData.h>
#import <Foundation/NSArray.h>
#import <Foundation/NSEnumerator.h>
#import <Foundation/NSMutableDictionary.h>
#import <Foundation/NSNumber.h>
#import <Foundation/NSPathUtilities.h>
#import <Foundation/NSFileManager.h>
#import <Foundation/NSCoder.h>
#import <AppKit/NSBezierPath.h>
#import <AppKit/NSBitmapImageRep.h>
#import <AppKit/NSColorList.h>
#import <AppKit/NSColorSpace.h>
#import <AppKit/NSFont.h>
#import <AppKit/NSFontDescriptor.h>
#import <AppKit/NSGlyphInfo.h>
#import <AppKit/NSGradient.h>
#import <AppKit/NSParagraphStyle.h>
#import <AppKit/NSShadow.h>
#import <AppKit/NSTextStorage.h>
#import <AppKit/NSTextTab.h>
#import <Foundation/NSAffineTransform.h>
#import <Foundation/NSCharacterSet.h>
#import <Foundation/NSDictionary.h>
#import <Foundation/NSException.h>
#import <Foundation/NSFileWrapper.h>
#import <Foundation/NSSet.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSSoundAdditions : NSObject {
@public
    NSData * _data;
    float _volume;
    BOOL _loops;
    id<NSSoundDelegate> _delegate;
    NSString * _name;
}
@end

@implementation _NSSoundAdditions

- (void)dealloc
{
    [_data release];
    [_name release];
    [super dealloc];
}

@end

static _NSSoundAdditions *_NSSoundAdditionsOf(NSSound *object)
{
    static char key;
    _NSSoundAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSSoundAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _data (_NSSoundAdditionsOf(self)->_data)
#define _volume (_NSSoundAdditionsOf(self)->_volume)
#define _loops (_NSSoundAdditionsOf(self)->_loops)
#define _delegate (_NSSoundAdditionsOf(self)->_delegate)
#define _name (_NSSoundAdditionsOf(self)->_name)

static NSString *const NSSoundPasteboardType = @"NXSoundPboardType";
static NSPasteboardType const DarlingNSSoundPboardType = @"NSSoundPboardType";
enum {
    DarlingPasteboardReadingAsData = 0,
    DarlingPasteboardReadingAsString = 1 << 0,
    DarlingPasteboardReadingAsPropertyList = 1 << 1,
    DarlingPasteboardReadingAsKeyedArchive = 1 << 2
};
static NSPasteboardType const DarlingNSSoundLegacyPboardType =
        @"NXSoundPboardType";

@implementation NSSound (Additions)

+ (BOOL) canInitWithPasteboard: (NSPasteboard *) pasteboard {
    return [[pasteboard types] containsObject: NSSoundPasteboardType];
}

+ (NSArray *)readableTypesForPasteboard:(NSPasteboard *)pasteboard {
    return [NSArray arrayWithObjects: DarlingNSSoundPboardType,
                                      DarlingNSSoundLegacyPboardType, nil];
}

+ (NSPasteboardReadingOptions)readingOptionsForType:(NSPasteboardType)type
                                          pasteboard:(NSPasteboard *)pasteboard {
    return DarlingPasteboardReadingAsData;
}

+ (BOOL) supportsSecureCoding {
    return YES;
}

- (void) encodeWithCoder: (NSCoder *) coder {
    if ([coder allowsKeyedCoding]) {
        [coder encodeObject: _name forKey: @"NSName"];
        [coder encodeObject: _data forKey: @"NSData"];
    } else {
        [coder encodeObject: _name];
        [coder encodeObject: _data];
    }
}

- (id) initWithCoder: (NSCoder *) coder {
    self = [self init];
    if (self) {
        if ([coder allowsKeyedCoding]) {
            _name = [[coder decodeObjectForKey: @"NSName"] copy];
            _data = [[coder decodeObjectForKey: @"NSData"] retain];
        } else {
            _name = [[coder decodeObject] copy];
            _data = [[coder decodeObject] retain];
        }
    }
    return self;
}

- (id) initWithPasteboard: (NSPasteboard *) pasteboard {
    NSData *data = [pasteboard dataForType: NSSoundPasteboardType];
    return [self initWithData: data];
}

- (id)initWithPasteboardPropertyList:(id)propertyList
                               ofType:(NSPasteboardType)type {
    if (([type isEqualToString: DarlingNSSoundPboardType] ||
         [type isEqualToString: DarlingNSSoundLegacyPboardType]) &&
        [propertyList isKindOfClass: [NSData class]])
        return [self initWithData: propertyList];
    [self release];
    return nil;
}

- (id)pasteboardPropertyListForType:(NSPasteboardType)type {
    if ([type isEqualToString: DarlingNSSoundPboardType] ||
        [type isEqualToString: DarlingNSSoundLegacyPboardType])
        return _data;
    return nil;
}

- (NSArray<NSPasteboardType> *)writableTypesForPasteboard:(NSPasteboard *)pasteboard {
    return [NSArray arrayWithObjects: DarlingNSSoundPboardType,
                                      DarlingNSSoundLegacyPboardType, nil];
}

- (void) writeToPasteboard: (NSPasteboard *) pasteboard {
    [pasteboard declareTypes: [NSArray arrayWithObject: NSSoundPasteboardType]
                       owner: nil];
    if (_data != nil)
        [pasteboard setData: _data forType: NSSoundPasteboardType];
}

@end
