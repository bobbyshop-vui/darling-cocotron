// NSSegmentedControl API that applications such as Xcode use.

#import <AppKit/NSAccessibilityElement.h>
#import <AppKit/NSSegmentedCell.h>
#import <AppKit/NSSegmentedControl.h>
#import <objc/runtime.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSSegmentedControlAdditions : NSObject {
@public
    NSMutableDictionary * _segmentAlignments;
    BOOL _springLoaded;
    NSSegmentDistribution _segmentDistribution;
    BOOL _segmentDistributionSet;
    NSColor * _selectedSegmentBezelColor;
}
@end

@implementation _NSSegmentedControlAdditions

- (void)dealloc
{
    [_segmentAlignments release];
    [_selectedSegmentBezelColor release];
    [super dealloc];
}

@end

static _NSSegmentedControlAdditions *_NSSegmentedControlAdditionsOf(NSSegmentedControl *object)
{
    static char key;
    _NSSegmentedControlAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSSegmentedControlAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _segmentAlignments (_NSSegmentedControlAdditionsOf(self)->_segmentAlignments)
#define _springLoaded (_NSSegmentedControlAdditionsOf(self)->_springLoaded)
#define _segmentDistribution (_NSSegmentedControlAdditionsOf(self)->_segmentDistribution)
#define _segmentDistributionSet (_NSSegmentedControlAdditionsOf(self)->_segmentDistributionSet)
#define _selectedSegmentBezelColor (_NSSegmentedControlAdditionsOf(self)->_selectedSegmentBezelColor)

static const char NSSegmentedControlSegmentElementsKey;

@implementation NSSegmentedControl (Additions)

// A group of radio buttons, so it is not ignored like a plain view.
- (BOOL) isAccessibilityElement {
    return YES;
}

- (NSArray *) accessibilityChildren {
    NSArray *elements = objc_getAssociatedObject(
            self, &NSSegmentedControlSegmentElementsKey);
    NSInteger count = [self segmentCount];
    if ((NSInteger) [elements count] != count) {
        NSMutableArray *resized = [NSMutableArray arrayWithCapacity: count];
        for (NSInteger segment = 0; segment < count; segment++) {
            if (segment < (NSInteger) [elements count]) {
                [resized addObject: [elements objectAtIndex: segment]];
                continue;
            }
            NSAccessibilityElement *element =
                    [[NSAccessibilityElement alloc] init];
            [element setAccessibilityElement: YES];
            [element setAccessibilityRole: NSAccessibilityRadioButtonRole];
            [element setAccessibilityParent: self];
            [resized addObject: element];
            [element release];
        }
        objc_setAssociatedObject(self, &NSSegmentedControlSegmentElementsKey,
                                 resized, OBJC_ASSOCIATION_RETAIN);
        elements = resized;
    }
    return elements;
}

- (NSTextAlignment) alignmentForSegment: (NSInteger) segment {
    NSNumber *value = [_segmentAlignments
            objectForKey: [NSNumber numberWithInteger: segment]];
    return value ? (NSTextAlignment) [value integerValue] : NSCenterTextAlignment;
}

- (BOOL) isSpringLoaded {
    return _springLoaded;
}

- (NSSegmentDistribution) segmentDistribution {
    // Defaults to NSSegmentDistributionFill, which is not the zero value.
    return _segmentDistribution == 0 && !_segmentDistributionSet
                   ? NSSegmentDistributionFill
                   : _segmentDistribution;
}

- (NSColor *) selectedSegmentBezelColor {
    return _selectedSegmentBezelColor;
}

- (void) setAlignment: (NSTextAlignment) alignment forSegment: (NSInteger) segment {
    if (_segmentAlignments == nil)
        _segmentAlignments = [[NSMutableDictionary alloc] init];
    [_segmentAlignments setObject: [NSNumber numberWithInteger: alignment]
                           forKey: [NSNumber numberWithInteger: segment]];
    [self setNeedsDisplay: YES];
}

- (void) setSegmentDistribution: (NSSegmentDistribution) value {
    _segmentDistribution = value;
    _segmentDistributionSet = YES;
    [self setNeedsDisplay: YES];
}

- (void) setSelectedSegmentBezelColor: (NSColor *) color {
    color = [color copy];
    [_selectedSegmentBezelColor release];
    _selectedSegmentBezelColor = color;
    [self setNeedsDisplay: YES];
}

- (void) setSpringLoaded: (BOOL) flag {
    _springLoaded = flag;
}

@end
