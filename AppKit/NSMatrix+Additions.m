// NSMatrix API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSCell.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSEvent.h>
#import <AppKit/NSFont.h>
#import <AppKit/NSGraphics.h>
#import <AppKit/NSMatrix.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSWindow.h>
#import <Foundation/NSKeyedArchiver.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSMatrixAdditions : NSObject {
@public
    BOOL _autorecalculatesCellSize;
}
@end

@implementation _NSMatrixAdditions
@end

static _NSMatrixAdditions *_NSMatrixAdditionsOf(NSMatrix *object)
{
    static char key;
    _NSMatrixAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSMatrixAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _autorecalculatesCellSize (_NSMatrixAdditionsOf(self)->_autorecalculatesCellSize)

@implementation NSMatrix (Additions)

- (BOOL) autorecalculatesCellSize {
    return _autorecalculatesCellSize;
}

- (void) insertColumn: (NSInteger) column {
    NSInteger i;

    if (column < 0)
        column = 0;
    if (column > _numberOfColumns)
        column = _numberOfColumns;

    for (i = _numberOfRows - 1; i >= 0; i--) {
        NSCell *cell = [self makeCellAtRow: i column: column];

        [_cells insertObject: cell atIndex: i * _numberOfColumns + column];
    }

    _numberOfColumns++;
}

- (void) selectText: (id) sender {
    NSCell *cell = [self keyCell];

    if (cell == nil || ![cell isEditable]) {
        NSInteger i, count = [_cells count];

        cell = nil;
        for (i = 0; i < count; i++) {
            NSCell *check = [_cells objectAtIndex: i];

            if ([check isEditable]) {
                cell = check;
                break;
            }
        }
    }

    if (cell != nil) {
        _keyCellIndex = [_cells indexOfObjectIdenticalTo: cell];
        [self _selectTextCell: cell];
    }
}

- (void) setAutorecalculatesCellSize: (BOOL) flag {
    _autorecalculatesCellSize = flag;
}

- (void) sortUsingSelector: (SEL) comparator {
    NSCell *selected = _selectedIndex >= 0 && _selectedIndex < [_cells count]
                               ? [_cells objectAtIndex: _selectedIndex]
                               : nil;
    NSCell *key = _keyCellIndex >= 0 && _keyCellIndex < [_cells count]
                          ? [_cells objectAtIndex: _keyCellIndex]
                          : nil;
    NSArray *sorted = [_cells sortedArrayUsingSelector: comparator];

    [_cells setArray: sorted];
    if (selected != nil)
        _selectedIndex = [_cells indexOfObjectIdenticalTo: selected];
    if (key != nil)
        _keyCellIndex = [_cells indexOfObjectIdenticalTo: key];
    [self setNeedsDisplay: YES];
}

- (BOOL) textShouldBeginEditing: (NSText *) textObject {
    if ([_delegate respondsToSelector: @selector(control:
                                                 textShouldBeginEditing:)])
        return [_delegate control: self textShouldBeginEditing: textObject];
    return YES;
}

- (BOOL) textShouldEndEditing: (NSText *) textObject {
    if ([_delegate respondsToSelector: @selector(control:
                                                 textShouldEndEditing:)])
        return [_delegate control: self textShouldEndEditing: textObject];
    return YES;
}

@end
