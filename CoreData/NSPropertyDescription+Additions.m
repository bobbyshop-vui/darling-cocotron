// NSPropertyDescription API that applications such as Xcode use.

#import <CoreData/NSPropertyDescription.h>
#import <Foundation/NSCoder.h>
#import <Foundation/NSRaise.h>
#import <objc/runtime.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSPropertyDescriptionAdditions : NSObject {
@public
    BOOL _propertyIndexed;
    NSString * _propertyVersionHashModifier;
}
@end

@implementation _NSPropertyDescriptionAdditions

- (void)dealloc
{
    [_propertyVersionHashModifier release];
    [super dealloc];
}

@end

static _NSPropertyDescriptionAdditions *_NSPropertyDescriptionAdditionsOf(NSPropertyDescription *object)
{
    static char key;
    _NSPropertyDescriptionAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSPropertyDescriptionAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _propertyIndexed (_NSPropertyDescriptionAdditionsOf(self)->_propertyIndexed)
#define _propertyVersionHashModifier (_NSPropertyDescriptionAdditionsOf(self)->_propertyVersionHashModifier)

@implementation NSPropertyDescription (Additions)

- (BOOL) isIndexed {
    return _propertyIndexed;
}

- (void) setIndexed: (BOOL) indexed {
    _propertyIndexed = indexed;
}

- (void) setVersionHashModifier: (NSString *) modifier {
    modifier = [modifier copy];
    [_propertyVersionHashModifier release];
    _propertyVersionHashModifier = modifier;
}

- (NSString *) versionHashModifier {
    return _propertyVersionHashModifier;
}

@end
