// NSImage API that applications such as Xcode use.

#import <AppKit/NSPasteboard.h>
#import <AppKit/NSAttributedString.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSImage.h>
#import <AppKit/NSSound.h>
#import <Foundation/NSItemProvider.h>
#import <Foundation/NSString.h>
#import <Foundation/NSURL.h>
#import <objc/runtime.h>

enum {
    DarlingPasteboardReadingAsData = 0,
    DarlingPasteboardReadingAsString = 1 << 0,
    DarlingPasteboardReadingAsPropertyList = 1 << 1,
    DarlingPasteboardReadingAsKeyedArchive = 1 << 2
};

@implementation NSImage (Additions)

+ (NSPasteboardReadingOptions)readingOptionsForType:(NSPasteboardType)type
                                          pasteboard:(NSPasteboard *)pasteboard {
    return DarlingPasteboardReadingAsData;
}

@end
