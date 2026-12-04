#import "NSInMemoryPersistentStore.h"
#import <CoreData/NSPersistentStoreCoordinator.h>

@implementation NSInMemoryPersistentStore

+ (NSDictionary *) metadataForPersistentStoreWithURL: (NSURL *) url
                                               error: (NSError **) error
{
    if (error != NULL)
        *error = nil;
    return nil;
}

- (BOOL)_readStoreURLOnInitialization {
    return NO;
}

- (NSString *) type {
    return NSInMemoryStoreType;
}

- (BOOL) load: (NSError **) errorp {
    if (errorp != NULL)
        *errorp = nil;
    return YES;
}

- (BOOL) save: (NSError **) error {
    if (error != NULL)
        *error = nil;
    return YES;
}

@end
