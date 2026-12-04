#import <AppKit/NSCell.h>

@implementation NSCell (Additions)

- (NSInteger) cellAttribute: (NSCellAttribute) parameter {
    switch ((NSInteger) parameter) {
    case NSCellDisabled:
        return [self isEnabled] ? 0 : 1;
    case 1: // NSCellState
        return [self state];
    case NSCellEditable:
        return [self isEditable] ? 1 : 0;
    case NSCellHighlighted:
        return [self isHighlighted] ? 1 : 0;
    case NSCellIsBordered:
        return [self isBordered] ? 1 : 0;
    case NSCellAllowsMixedState:
        return [self allowsMixedState] ? 1 : 0;
    default:
        return 0;
    }
}

- (void) setCellAttribute: (NSCellAttribute) parameter to: (NSInteger) value {
    switch ((NSInteger) parameter) {
    case NSCellDisabled:
        [self setEnabled: value == 0];
        break;
    case 1: // NSCellState
        [self setState: value];
        break;
    case NSCellEditable:
        [self setEditable: value != 0];
        break;
    case NSCellHighlighted:
        [self setHighlighted: value != 0];
        break;
    case NSCellIsBordered:
        [self setBordered: value != 0];
        break;
    case NSCellAllowsMixedState:
        [self setAllowsMixedState: value != 0];
        break;
    default:
        break;
    }
}

@end
