// NSText API that applications such as Xcode use.

#import <AppKit/NSRaise.h>
#import <AppKit/NSText.h>
#import <AppKit/NSTextView.h>
#import <AppKit/NSPasteboard.h>
#import <AppKit/NSScrollView.h>
#import <objc/runtime.h>

@implementation NSText (Additions)

- (void) copy: (id) sender {
    NSRange range = [self selectedRange];

    if (range.length == 0)
        return;

    NSPasteboard *pasteboard = [NSPasteboard generalPasteboard];
    NSMutableArray *types = [NSMutableArray arrayWithObject: NSStringPboardType];
    NSData *rtf = nil;

    if ([self isRichText]) {
        rtf = [self RTFFromRange: range];
        if (rtf != nil)
            [types addObject: NSRTFPboardType];
    }

    [pasteboard declareTypes: types owner: nil];
    [pasteboard setString: [[self string] substringWithRange: range]
                  forType: NSStringPboardType];
    if (rtf != nil)
        [pasteboard setData: rtf forType: NSRTFPboardType];
}

- (void) paste: (id) sender {
    if (![self isEditable])
        return;

    NSPasteboard *pasteboard = [NSPasteboard generalPasteboard];
    NSRange range = [self selectedRange];

    if ([self isRichText]) {
        NSData *rtf = [pasteboard dataForType: NSRTFPboardType];
        if (rtf != nil) {
            [self replaceCharactersInRange: range withRTF: rtf];
            return;
        }
    }

    NSString *string = [pasteboard stringForType: NSStringPboardType];
    if (string != nil)
        [self replaceCharactersInRange: range withString: string];
}

@end
