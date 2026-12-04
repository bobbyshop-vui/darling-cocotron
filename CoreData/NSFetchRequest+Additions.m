// NSFetchRequest API that applications such as Xcode use.

#import <CoreData/NSEntityDescription.h>
#import <CoreData/NSFetchRequest.h>
#import <CoreData/NSManagedObject.h>
#import <CoreData/NSManagedObjectContext.h>
#import <Foundation/NSRaise.h>
#import <Foundation/NSCoder.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSFetchRequestAdditions : NSObject {
@public
    NSString * _fetchEntityName;
}
@end

@implementation _NSFetchRequestAdditions

- (void)dealloc
{
    [_fetchEntityName release];
    [super dealloc];
}

@end

static _NSFetchRequestAdditions *_NSFetchRequestAdditionsOf(NSFetchRequest *object)
{
    static char key;
    _NSFetchRequestAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSFetchRequestAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _fetchEntityName (_NSFetchRequestAdditionsOf(self)->_fetchEntityName)

@implementation NSFetchRequest (Additions)

- (void) setEntityName: (NSString *) value {
    value = [value copy];
    [_fetchEntityName release];
    _fetchEntityName = value;
}

@end
