// NSFilePromiseReceiver API that applications such as Xcode use.

#import <AppKit/NSFilePromiseReceiver.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSFilePromiseReceiverAdditions : NSObject {
@public
    NSPasteboardType _promiseType;
    NSArray * _fileURLs;
}
@end

@implementation _NSFilePromiseReceiverAdditions

- (void)dealloc
{
    [_fileURLs release];
    [super dealloc];
}

@end

static _NSFilePromiseReceiverAdditions *_NSFilePromiseReceiverAdditionsOf(NSFilePromiseReceiver *object)
{
    static char key;
    _NSFilePromiseReceiverAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSFilePromiseReceiverAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _promiseType (_NSFilePromiseReceiverAdditionsOf(self)->_promiseType)
#define _fileURLs (_NSFilePromiseReceiverAdditionsOf(self)->_fileURLs)

static NSString *const PromisedFileContentType = @"com.apple.pasteboard.promised-file-content-type";
static NSString *const PromisedFileURLType = @"com.apple.pasteboard.promised-file-url";

@implementation NSFilePromiseReceiver (Additions)

- (id)initWithPasteboardPropertyList:(id)propertyList ofType:(NSPasteboardType)type
{
    if ((self = [self init]) == nil)
        return nil;

    _promiseType = [type copy];
    if ([type isEqualToString:PromisedFileContentType]) {
        if ([propertyList isKindOfClass:[NSString class]]) {
            [_fileTypes release];
            _fileTypes = [[NSArray alloc] initWithObjects:propertyList, nil];
        }
    } else if ([type isEqualToString:PromisedFileURLType]) {
        NSURL *url = nil;
        if ([propertyList isKindOfClass:[NSURL class]])
            url = propertyList;
        else if ([propertyList isKindOfClass:[NSString class]])
            url = [NSURL URLWithString:propertyList];
        if (url != nil) {
            [_fileURLs release];
            _fileURLs = [[NSArray alloc] initWithObjects:url, nil];
        }
    } else if ([type isEqualToString:NSFilesPromisePboardType]) {
        if ([propertyList isKindOfClass:[NSArray class]]) {
            [_fileTypes release];
            _fileTypes = [propertyList copy];
        }
    }
    return self;
}

@end
