// NSTextView API that applications such as Xcode use.

#import <AppKit/NSCollectionView.h>
#import <AppKit/NSDragging.h>
#import <AppKit/NSOutlineView.h>
#import <AppKit/NSTableView.h>
#import <AppKit/NSTextView.h>
#import <AppKit/NSAttributedString.h>
#import <AppKit/NSLayoutManager.h>
#import <AppKit/NSWindow.h>
#import <AppKit/NSTextContainer.h>
#import <AppKit/NSTextStorage.h>
#import <objc/runtime.h>
#import "NSTextViewSharedData.h"
#import <AppKit/NSApplication.h>
#import <AppKit/NSClipView.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSControl.h>
#import <AppKit/NSController.h>
#import <AppKit/NSCursor.h>
#import <AppKit/NSDisplay.h>
#import <AppKit/NSEvent.h>
#import <AppKit/NSFont.h>
#import <AppKit/NSFontManager.h>
#import <AppKit/NSGraphics.h>
#import <AppKit/NSGraphicsContext.h>
#import <AppKit/NSGraphicsStyle.h>
#import <AppKit/NSImage.h>
#import <AppKit/NSMenu.h>
#import <AppKit/NSMenuItem.h>
#import <AppKit/NSPasteboard.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSRichTextReader.h>
#import <AppKit/NSRichTextWriter.h>
#import <AppKit/NSRulerMarker.h>
#import <AppKit/NSRulerView.h>
#import <AppKit/NSScrollView.h>
#import <AppKit/NSSpellChecker.h>
#import <AppKit/NSStringDrawing.h>
#import <AppKit/NSTextTab.h>
#import <Foundation/NSKeyedArchiver.h>
#import "NSRulerMarker+NSTextExtensions.h"
#import "NSUndoTextOperation.h"
#import <objc/runtime.h>

static NSRange NSTextViewXcodeClampedRange(NSRange range, NSUInteger length) {
    if (range.location == NSNotFound || range.location > length)
        return NSMakeRange(NSNotFound, 0);

    if (range.length > length - range.location)
        range.length = length - range.location;
    return range;
}

@implementation NSTextView (Additions)

- (NSAttributedString *) attributedSubstringFromRange: (NSRange) range {
    NSUInteger length = [[self textStorage] length];
    range = NSTextViewXcodeClampedRange(range, length);
    if (range.location == NSNotFound)
        return nil;
    return [[self textStorage] attributedSubstringFromRange: range];
}

- (NSDragOperation) draggingSession: (NSDraggingSession *) session
    sourceOperationMaskForDraggingContext: (NSDraggingContext) context
{
	(void)session;
	return context == NSDraggingContextOutsideApplication
			? NSDragOperationCopy
			: NSDragOperationEvery;
}

- (BOOL) validateUserInterfaceItem: (id<NSValidatedUserInterfaceItem>) item {
    SEL action = [item action];

    return action != NULL && [self respondsToSelector: action];
}

@end
