// NSCollectionView API that applications such as Xcode use. The collection view
// has no animations: every change lays it out again.

#import <AppKit/NSCollectionView.h>
#import <Foundation/NSIndexSet.h>
#import <Foundation/NSSet.h>
#import <objc/runtime.h>

@implementation NSCollectionView (Additions)

- (void) insertItemsAtIndexPaths: (NSSet *) indexPaths {
    [self reloadData];
}

- (void) deleteItemsAtIndexPaths: (NSSet *) indexPaths {
    [self reloadData];
}

- (void) reloadItemsAtIndexPaths: (NSSet *) indexPaths {
    [self reloadData];
}

- (void) insertSections: (NSIndexSet *) sections {
    [self reloadData];
}

- (void) deleteSections: (NSIndexSet *) sections {
    [self reloadData];
}

- (void) reloadSections: (NSIndexSet *) sections {
    [self reloadData];
}

- (void) performBatchUpdates: (void (^)(void)) updates
           completionHandler: (void (^)(BOOL finished)) completionHandler
{
    if (updates != nil)
        updates();
    if (completionHandler != nil)
        completionHandler(YES);
}

- (id) prefetchDataSource {
    return objc_getAssociatedObject(self, @selector(prefetchDataSource));
}

- (void) setPrefetchDataSource: (id) dataSource {
    objc_setAssociatedObject(self, @selector(prefetchDataSource), dataSource,
                             OBJC_ASSOCIATION_ASSIGN);
}

@end
