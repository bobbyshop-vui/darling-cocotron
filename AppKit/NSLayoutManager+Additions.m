// NSLayoutManager API that applications such as Xcode use.

#import <AppKit/NSBezierPath.h>
#import <AppKit/NSGlyphGenerator.h>
#import <AppKit/NSGraphicsContextFunctions.h>
#import <AppKit/NSImage.h>
#import <AppKit/NSLayoutManager.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSTextAttachment.h>
#import <AppKit/NSTextContainer.h>
#import <AppKit/NSTextStorage.h>
#import <AppKit/NSTextView.h>
#import <AppKit/NSTypesetter.h>
#import <AppKit/NSWindow.h>
#import <AppKit/NSAttributedString.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSGraphics.h>
#import <AppKit/NSParagraphStyle.h>
#import <AppKit/NSStringDrawing.h>
#import <ApplicationServices/ApplicationServices.h>
#import <Foundation/NSKeyedArchiver.h>
#import <Foundation/NSRaiseException.h>
#import <Foundation/NSRangeEntries.h>
#import "NSRulerMarker+NSTextExtensions.h"
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSLayoutManagerAdditions : NSObject {
@public
    NSInteger _lmTypesetterBehavior;
    BOOL _lmTypesetterBehaviorSet;
}
@end

@implementation _NSLayoutManagerAdditions
@end

static _NSLayoutManagerAdditions *_NSLayoutManagerAdditionsOf(NSLayoutManager *object)
{
    static char key;
    _NSLayoutManagerAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSLayoutManagerAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _lmTypesetterBehavior (_NSLayoutManagerAdditionsOf(self)->_lmTypesetterBehavior)
#define _lmTypesetterBehaviorSet (_NSLayoutManagerAdditionsOf(self)->_lmTypesetterBehaviorSet)

@implementation NSLayoutManager (Additions)

- (void) setTypesetterBehavior: (NSInteger) behavior {
    _lmTypesetterBehavior = behavior;
    _lmTypesetterBehaviorSet = YES;
}

- (NSInteger) typesetterBehavior {
    // NSTypesetterLatestBehavior is -1 in the SDK
    return _lmTypesetterBehaviorSet ? _lmTypesetterBehavior : -1;
}

- (NSGlyph) glyphAtIndex: (NSUInteger) glyphIndex isValidIndex: (BOOL *) isValid {
    BOOL valid = glyphIndex < [self numberOfGlyphs];
    NSGlyph glyphs[2] = {0, 0};

    if (valid)
        [self getGlyphs: glyphs range: NSMakeRange(glyphIndex, 1)];
    if (isValid != NULL)
        *isValid = valid;
    return glyphs[0];
}

- (NSGlyph) glyphAtIndex: (NSUInteger) glyphIndex {
    BOOL valid = NO;
    NSGlyph glyph = [self glyphAtIndex: glyphIndex isValidIndex: &valid];

    if (!valid)
        [NSException raise: NSRangeException
                    format: @"-[%@ %s] glyph index %lu out of range", [self class],
                            sel_getName(_cmd), (unsigned long) glyphIndex];
    return glyph;
}

- (NSUInteger) glyphIndexForCharacterAtIndex: (NSUInteger) charIndex {
    if (charIndex >= [[self textStorage] length])
        return [self numberOfGlyphs];
    return [self glyphRangeForCharacterRange: NSMakeRange(charIndex, 1)
                        actualCharacterRange: NULL].location;
}

- (void) showAttachmentCell: (NSCell *) cell
                     inRect: (NSRect) rect
             characterIndex: (NSUInteger) attachmentIndex
{
    NSTextView *textView = [self textViewForBeginningOfSelection];

    if ([cell respondsToSelector: @selector(drawWithFrame:inView:characterIndex:layoutManager:)])
        [(id<NSTextAttachmentCell>) cell drawWithFrame: rect
                                                inView: textView
                                        characterIndex: attachmentIndex
                                         layoutManager: self];
    else
        [cell drawWithFrame: rect inView: textView];
}

// Line fragments are never truncated by this layout manager.
- (NSRange) truncatedGlyphRangeInLineFragmentForGlyphAtIndex: (NSUInteger) glyphIndex {
    return NSMakeRange(NSNotFound, 0);
}

@end
