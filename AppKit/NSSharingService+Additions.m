// NSSharingService API that applications such as Xcode use.

#import <AppKit/NSSharingService.h>
#import <AppKit/NSImage.h>
#import <Foundation/NSError.h>
#import <Foundation/NSString.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSSharingServiceAdditions : NSObject {
@public
    NSString * _accountName;
    NSString * _subject;
}
@end

@implementation _NSSharingServiceAdditions

- (void)dealloc
{
    [_accountName release];
    [_subject release];
    [super dealloc];
}

@end

static _NSSharingServiceAdditions *_NSSharingServiceAdditionsOf(NSSharingService *object)
{
    static char key;
    _NSSharingServiceAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSSharingServiceAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _accountName (_NSSharingServiceAdditionsOf(self)->_accountName)
#define _subject (_NSSharingServiceAdditionsOf(self)->_subject)

@implementation NSSharingService (Additions)

- (NSString *) accountName {
    return _accountName;
}

- (void) setSubject: (NSString *) subject {
    if (_subject != subject) {
        [_subject release];
        _subject = [subject copy];
    }
}

- (NSString *) subject {
    return _subject;
}

@end
