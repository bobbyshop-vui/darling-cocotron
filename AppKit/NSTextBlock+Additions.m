// NSTextBlock API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSEvent.h>
#import <AppKit/NSFontCollection.h>
#import <AppKit/NSLayoutConstraint.h>
#import <AppKit/NSMovie.h>
#import <AppKit/NSPrinter.h>
#import <AppKit/NSSlider.h>
#import <AppKit/NSSplitViewItem.h>
#import <AppKit/NSTextAttachment.h>
#import <AppKit/NSTextBlock.h>
#import <AppKit/NSTextList.h>
#import <AppKit/NSTrackingArea.h>
#import <Foundation/NSData.h>
#import <Foundation/NSCoder.h>
#import <Foundation/NSGeometry.h>
#import <Foundation/NSValue.h>
#import <objc/runtime.h>
#import <string.h>
#import <objc/runtime.h>

static NSData *XcodeDataFromBytes(const void *bytes, NSUInteger length)
{
    return [NSData dataWithBytes:bytes length:length];
}

static void XcodeDecodeBytes(NSCoder *coder, NSString *key, void *destination,
                             NSUInteger length)
{
    NSData *data = [coder decodeObjectForKey:key];
    if ([data isKindOfClass:[NSData class]] && [data length] == length)
        memcpy(destination, [data bytes], length);
}

@implementation NSTextBlock (Additions)

- (id)copyWithZone:(NSZone *)zone
{
    NSTextBlock *copy = [[self class] allocWithZone:zone];
    copy->_backgroundColor = [_backgroundColor copy];
    copy->_borderColors = [_borderColors mutableCopy];
    copy->_verticalAlignment = _verticalAlignment;
    copy->_contentWidth = _contentWidth;
    copy->_contentWidthValueType = _contentWidthValueType;
    memcpy(copy->_dimensionValues, _dimensionValues, sizeof(_dimensionValues));
    memcpy(copy->_dimensionValueTypes, _dimensionValueTypes,
           sizeof(_dimensionValueTypes));
    memcpy(copy->_layerWidths, _layerWidths, sizeof(_layerWidths));
    memcpy(copy->_layerValueTypes, _layerValueTypes, sizeof(_layerValueTypes));
    return copy;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:_backgroundColor forKey:@"NSTextBlockBackgroundColor"];
    [coder encodeObject:_borderColors forKey:@"NSTextBlockBorderColors"];
    [coder encodeInteger:_verticalAlignment
                  forKey:@"NSTextBlockVerticalAlignment"];
    [coder encodeDouble:_contentWidth forKey:@"NSTextBlockContentWidth"];
    [coder encodeInteger:_contentWidthValueType
                  forKey:@"NSTextBlockContentWidthValueType"];
    [coder encodeObject:XcodeDataFromBytes(_dimensionValues,
                                           sizeof(_dimensionValues))
                 forKey:@"NSTextBlockDimensionValues"];
    [coder encodeObject:XcodeDataFromBytes(_dimensionValueTypes,
                                           sizeof(_dimensionValueTypes))
                 forKey:@"NSTextBlockDimensionValueTypes"];
    [coder encodeObject:XcodeDataFromBytes(_layerWidths, sizeof(_layerWidths))
                 forKey:@"NSTextBlockLayerWidths"];
    [coder encodeObject:XcodeDataFromBytes(_layerValueTypes,
                                           sizeof(_layerValueTypes))
                 forKey:@"NSTextBlockLayerValueTypes"];
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super init];
    if (self != nil) {
        _backgroundColor = [[coder decodeObjectForKey:@"NSTextBlockBackgroundColor"] copy];
        _borderColors = [[coder decodeObjectForKey:@"NSTextBlockBorderColors"] mutableCopy];
        _verticalAlignment = (NSTextBlockVerticalAlignment)
                [coder decodeIntegerForKey:@"NSTextBlockVerticalAlignment"];
        _contentWidth = [coder decodeDoubleForKey:@"NSTextBlockContentWidth"];
        _contentWidthValueType = (NSTextBlockValueType)
                [coder decodeIntegerForKey:@"NSTextBlockContentWidthValueType"];
        XcodeDecodeBytes(coder, @"NSTextBlockDimensionValues", _dimensionValues,
                         sizeof(_dimensionValues));
        XcodeDecodeBytes(coder, @"NSTextBlockDimensionValueTypes",
                         _dimensionValueTypes, sizeof(_dimensionValueTypes));
        XcodeDecodeBytes(coder, @"NSTextBlockLayerWidths", _layerWidths,
                         sizeof(_layerWidths));
        XcodeDecodeBytes(coder, @"NSTextBlockLayerValueTypes", _layerValueTypes,
                         sizeof(_layerValueTypes));
    }
    return self;
}

@end
