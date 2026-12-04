// NSTreeNode API that applications such as Xcode use.

#import <AppKit/NSTreeNode.h>
#import <Foundation/NSIndexPath.h>
#import <Foundation/NSSortDescriptor.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSTreeNodeAdditions : NSObject {
@public
    NSTreeNode * _tnParentNode;
    NSMutableArray * _tnChildNodes;
}
@end

@implementation _NSTreeNodeAdditions

- (void)dealloc
{
    [_tnParentNode release];
    [_tnChildNodes release];
    [super dealloc];
}

@end

static _NSTreeNodeAdditions *_NSTreeNodeAdditionsOf(NSTreeNode *object)
{
    static char key;
    _NSTreeNodeAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSTreeNodeAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _tnParentNode (_NSTreeNodeAdditionsOf(self)->_tnParentNode)
#define _tnChildNodes (_NSTreeNodeAdditionsOf(self)->_tnChildNodes)

@implementation NSTreeNode (Additions)

- (NSMutableArray *) _storage {
    return _tnChildNodes;
}

@end
