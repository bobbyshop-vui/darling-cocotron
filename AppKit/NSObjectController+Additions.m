// NSObjectController API that applications such as Xcode use.

#import "NSControllerSelectionProxy.h"
#import "NSObservationProxy.h"
#import <AppKit/NSObjectController.h>
#import <Foundation/NSKeyValueObserving.h>
#import <Foundation/NSKeyedArchiver.h>
#import <Foundation/NSSet.h>
#import <Foundation/NSString.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSObjectControllerAdditions : NSObject {
@public
    NSString * _entityName;
    NSPredicate * _fetchPredicate;
    NSManagedObjectContext * _managedObjectContext;
    BOOL _usesLazyFetching;
}
@end

@implementation _NSObjectControllerAdditions

- (void)dealloc
{
    [_entityName release];
    [_fetchPredicate release];
    [_managedObjectContext release];
    [super dealloc];
}

@end

static _NSObjectControllerAdditions *_NSObjectControllerAdditionsOf(NSObjectController *object)
{
    static char key;
    _NSObjectControllerAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSObjectControllerAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _entityName (_NSObjectControllerAdditionsOf(self)->_entityName)
#define _fetchPredicate (_NSObjectControllerAdditionsOf(self)->_fetchPredicate)
#define _managedObjectContext (_NSObjectControllerAdditionsOf(self)->_managedObjectContext)
#define _usesLazyFetching (_NSObjectControllerAdditionsOf(self)->_usesLazyFetching)

@protocol NSValidatedUserInterfaceItem;

@implementation NSObjectController (Additions)

- (NSFetchRequest *) defaultFetchRequest {
    if (_entityName == nil)
        return nil;

    id requestClass = NSClassFromString(@"NSFetchRequest");
    if (requestClass == nil)
        return nil;

    id request = [[[requestClass alloc] init] autorelease];
    [request setEntityName: _entityName];
    if (_fetchPredicate != nil)
        [request setPredicate: _fetchPredicate];
    return request;
}

- (NSString *) entityName {
    return _entityName;
}

- (NSPredicate *) fetchPredicate {
    return _fetchPredicate;
}

- (BOOL) fetchWithRequest: (NSFetchRequest *) fetchRequest
                    merge: (BOOL) merge
                    error: (NSError **) error
{
    if (fetchRequest == nil)
        fetchRequest = [self defaultFetchRequest];

    if (fetchRequest == nil || _managedObjectContext == nil) {
        if (error != NULL)
            *error = [NSError errorWithDomain: NSCocoaErrorDomain
                                         code: 134060
                                     userInfo: nil];
        return NO;
    }

    id context = _managedObjectContext;
    NSArray *results = [context executeFetchRequest: fetchRequest error: error];
    if (results == nil)
        return NO;

    if ([self respondsToSelector: @selector(arrangedObjects)]) {
        NSMutableArray *newContent = [NSMutableArray array];
        if (merge && [_content isKindOfClass: [NSArray class]])
            [newContent addObjectsFromArray: _content];
        for (id object in results) {
            if (![newContent containsObject: object])
                [newContent addObject: object];
        }
        [self setContent: newContent];
    } else if (!(merge && _content != nil) && [results count] > 0) {
        [self setContent: [results objectAtIndex: 0]];
    }
    return YES;
}

- (NSManagedObjectContext *) managedObjectContext {
    return _managedObjectContext;
}

- (void) setEntityName: (NSString *) name {
    if (name != _entityName) {
        [_entityName release];
        _entityName = [name copy];
    }
}

- (void) setFetchPredicate: (NSPredicate *) predicate {
    if (predicate != _fetchPredicate) {
        [_fetchPredicate release];
        _fetchPredicate = [predicate retain];
    }
}

- (void) setManagedObjectContext: (NSManagedObjectContext *) context {
    if (context != _managedObjectContext) {
        [_managedObjectContext release];
        _managedObjectContext = [context retain];
    }
}

- (void) setUsesLazyFetching: (BOOL) flag {
    _usesLazyFetching = flag;
}

- (BOOL) usesLazyFetching {
    return _usesLazyFetching;
}

- (BOOL) validateUserInterfaceItem: (id<NSValidatedUserInterfaceItem>) item {
    SEL action = [item action];

    if (action == @selector(add:))
        return [self canAdd];
    if (action == @selector(remove:))
        return [self canRemove];
    if (action == @selector(fetch:))
        return _managedObjectContext != nil;
    return [self respondsToSelector: action];
}

@end
