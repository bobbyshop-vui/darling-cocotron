// NSPredicateEditorRowTemplate API that applications such as Xcode use.

#import <AppKit/NSPredicateEditorRowTemplate.h>
#import <Foundation/Foundation.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSPredicateEditorRowTemplateAdditions : NSObject {
@public
    NSUInteger _rightAttributeType;
}
@end

@implementation _NSPredicateEditorRowTemplateAdditions
@end

static _NSPredicateEditorRowTemplateAdditions *_NSPredicateEditorRowTemplateAdditionsOf(NSPredicateEditorRowTemplate *object)
{
    static char key;
    _NSPredicateEditorRowTemplateAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSPredicateEditorRowTemplateAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _rightAttributeType (_NSPredicateEditorRowTemplateAdditionsOf(self)->_rightAttributeType)

@protocol _NSPERTEntity;
@protocol _NSPERTAttribute;

@implementation NSPredicateEditorRowTemplate (Additions)

- (void) encodeWithCoder: (NSCoder *) coder {
    if ([coder allowsKeyedCoding]) {
        [coder encodeObject: _leftExpressions forKey: @"NSLeftExpressions"];
        [coder encodeObject: _rightExpressions forKey: @"NSRightExpressions"];
        [coder encodeObject: _operators forKey: @"NSOperators"];
        [coder encodeObject: _compoundTypes forKey: @"NSCompoundTypes"];
        [coder encodeInteger: _modifier forKey: @"NSModifier"];
        [coder encodeInteger: _options forKey: @"NSOptions"];
        [coder encodeInteger: _rightAttributeType forKey: @"NSRightAttributeType"];
    }
}

@end
