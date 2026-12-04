// CAGradientLayer API that applications such as Xcode use.

#import <QuartzCore/CAGradientLayer.h>
#import <objc/runtime.h>

@implementation CAGradientLayer (Additions)

+ (id) defaultValueForKey: (NSString *) key {
    if ([key isEqualToString: @"startPoint"]) {
        CGPoint point = CGPointMake(0.5, 0.0);
        return [NSValue valueWithBytes: &point objCType: @encode(CGPoint)];
    }
    if ([key isEqualToString: @"endPoint"]) {
        CGPoint point = CGPointMake(0.5, 1.0);
        return [NSValue valueWithBytes: &point objCType: @encode(CGPoint)];
    }
    if ([key isEqualToString: @"type"])
        return kCAGradientLayerAxial;
    return [super defaultValueForKey: key];
}

+ (BOOL) needsDisplayForKey: (NSString *) key {
    return [key isEqualToString: @"colors"] ||
           [key isEqualToString: @"locations"] ||
           [key isEqualToString: @"startPoint"] ||
           [key isEqualToString: @"endPoint"] ||
           [key isEqualToString: @"type"] || [super needsDisplayForKey: key];
}

@end
