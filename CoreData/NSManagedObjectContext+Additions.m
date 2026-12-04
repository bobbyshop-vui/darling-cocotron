// NSManagedObjectContext API that applications such as Xcode use.

#import "NSEntityDescription-Private.h"
#import "NSManagedObject-Private.h"
#import "NSManagedObjectID-Private.h"
#import "NSPersistentStoreCoordinator-Private.h"
#import <CoreData/CoreDataErrors.h>
#import <CoreData/NSAtomicStore.h>
#import <CoreData/NSEntityDescription.h>
#import <CoreData/NSFetchRequest.h>
#import <CoreData/NSManagedObject.h>
#import <CoreData/NSManagedObjectContext.h>
#import <CoreData/NSManagedObjectModel.h>
#import <CoreData/NSPersistentStore.h>
#import <CoreData/NSRelationshipDescription.h>
#import <Foundation/NSRaise.h>
#import <Foundation/NSUndoManager.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSManagedObjectContextAdditions : NSObject {
@public
    NSMutableDictionary * _contextUserInfo;
}
@end

@implementation _NSManagedObjectContextAdditions

- (void)dealloc
{
    [_contextUserInfo release];
    [super dealloc];
}

@end

static _NSManagedObjectContextAdditions *_NSManagedObjectContextAdditionsOf(NSManagedObjectContext *object)
{
    static char key;
    _NSManagedObjectContextAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSManagedObjectContextAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _contextUserInfo (_NSManagedObjectContextAdditionsOf(self)->_contextUserInfo)

@implementation NSManagedObjectContext (Additions)

- (NSMutableDictionary *) userInfo {
    return _contextUserInfo;
}

@end
