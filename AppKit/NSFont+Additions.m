// NSFont API that applications such as Xcode use.

#import <AppKit/NSFont.h>
#import <AppKit/NSFontDescriptor.h>
#import <AppKit/NSFontFamily.h>
#import <AppKit/NSFontTypeface.h>
#import <AppKit/NSGraphicsContextFunctions.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSWindow.h>
#import <ApplicationServices/ApplicationServices.h>
#import <Foundation/NSByteOrder.h>
#import <Foundation/NSKeyedArchiver.h>
#import <Onyx2D/O2Font.h>
#import <objc/runtime.h>

@implementation NSFont (Additions)

- (BOOL) isVertical {
    if (_ctFont != NULL)
        return (CTFontGetSymbolicTraits(_ctFont) & kCTFontVerticalTrait) != 0;
    return [_name hasPrefix: @"@"];
}

@end
