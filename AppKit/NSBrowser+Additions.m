// NSBrowser API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSBrowser.h>
#import <AppKit/NSBrowserCell.h>
#import <AppKit/NSClipView.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSGraphicsStyle.h>
#import <AppKit/NSMatrix.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSScrollView.h>
#import <AppKit/NSScroller.h>
#import <AppKit/NSStringDrawer.h>
#import <AppKit/NSStringDrawing.h>
#import <AppKit/NSWindow.h>
#import <Foundation/NSKeyedArchiver.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSBrowserAdditions : NSObject {
@public
    NSString * _pathSeparator;
    NSDragOperation _draggingSourceMaskLocal;
    NSDragOperation _draggingSourceMaskRemote;
    NSMutableDictionary * _columnWidths;
}
@end

@implementation _NSBrowserAdditions

- (void)dealloc
{
    [_pathSeparator release];
    [_columnWidths release];
    [super dealloc];
}

@end

static _NSBrowserAdditions *_NSBrowserAdditionsOf(NSBrowser *object)
{
    static char key;
    _NSBrowserAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSBrowserAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _pathSeparator (_NSBrowserAdditionsOf(self)->_pathSeparator)
#define _draggingSourceMaskLocal (_NSBrowserAdditionsOf(self)->_draggingSourceMaskLocal)
#define _draggingSourceMaskRemote (_NSBrowserAdditionsOf(self)->_draggingSourceMaskRemote)
#define _columnWidths (_NSBrowserAdditionsOf(self)->_columnWidths)

@implementation NSBrowser (Additions)

- (BOOL) getRow: (NSInteger *) row
          column: (NSInteger *) column
        forPoint: (NSPoint) point
{
    NSInteger i;

    for (i = [self firstVisibleColumn]; i <= [self lastVisibleColumn] &&
                                        i < [_matrices count];
         i++) {
        if (!NSPointInRect(point, [self frameOfColumn: i]))
            continue;

        NSMatrix *matrix = [self matrixInColumn: i];
        NSInteger r = -1, c = -1;
        NSPoint local = [matrix convertPoint: point fromView: self];

        if ([matrix getRow: &r column: &c forPoint: local]) {
            if (row != NULL)
                *row = r;
            if (column != NULL)
                *column = i;
            return YES;
        }
        break;
    }

    if (row != NULL)
        *row = -1;
    if (column != NULL)
        *column = -1;
    return NO;
}

- (BOOL) isLoaded {
    return [_matrices count] > 0;
}

- (NSString *) pathSeparator {
    return _pathSeparator != nil ? _pathSeparator : @"/";
}

- (void) setDraggingSourceOperationMask: (NSDragOperation) mask
                               forLocal: (BOOL) isLocal
{
    if (isLocal)
        _draggingSourceMaskLocal = mask;
    else
        _draggingSourceMaskRemote = mask;
}

- (void) setPathSeparator: (NSString *) separator {
    if (separator != _pathSeparator) {
        [_pathSeparator release];
        _pathSeparator = [separator copy];
    }
}

- (void) setSelectionIndexPath: (NSIndexPath *) indexPath {
    NSUInteger i, length = [indexPath length];

    if ([_matrices count] == 0)
        [self loadColumnZero];

    if (length == 0) {
        [[self matrixInColumn: 0] deselectAllCells];
        _selectedColumn = -1;
        [self _unloadAfterColumn: 0];
        return;
    }

    for (i = 0; i < length; i++) {
        NSUInteger row = [indexPath indexAtPosition: i];
        NSMatrix *matrix = [self matrixInColumn: i];

        if (matrix == nil || row >= [matrix numberOfRows])
            break;
        [self selectRow: row inColumn: i];
    }
}

- (void) setWidth: (CGFloat) width ofColumn: (NSInteger) column {
    if (column < 0) {
        _defaultColumnWidth = width;
        return;
    }

    if (_columnResizingType == NSBrowserAutoColumnResizing)
        return;

    if (_columnWidths == nil)
        _columnWidths = [[NSMutableDictionary alloc] init];
    [_columnWidths setObject: [NSNumber numberWithDouble: width]
                      forKey: [NSNumber numberWithInteger: column]];
    [self setNeedsDisplay: YES];
}

- (CGFloat) widthOfColumn: (NSInteger) column {
    if (_columnResizingType == NSBrowserAutoColumnResizing)
        return [self frameOfColumn: column].size.width;

    NSNumber *width = [_columnWidths
            objectForKey: [NSNumber numberWithInteger: column]];

    return width != nil ? [width doubleValue] : _defaultColumnWidth;
}

@end
