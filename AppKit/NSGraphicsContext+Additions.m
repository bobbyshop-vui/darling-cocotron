// NSGraphicsContext API that applications such as Xcode use.

#import <AppKit/NSBitmapImageRep-Private.h>
#import <AppKit/NSCachedImageRep.h>
#import <AppKit/NSGraphicsContext.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSWindow-Private.h>
#import <ApplicationServices/ApplicationServices.h>
#import <QuartzCore/CIContext.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSGraphicsContextAdditions : NSObject {
@public
    NSDictionary * _attributes;
}
@end

@implementation _NSGraphicsContextAdditions

- (void)dealloc
{
    [_attributes release];
    [super dealloc];
}

@end

static _NSGraphicsContextAdditions *_NSGraphicsContextAdditionsOf(NSGraphicsContext *object)
{
    static char key;
    _NSGraphicsContextAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSGraphicsContextAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _attributes (_NSGraphicsContextAdditionsOf(self)->_attributes)

@implementation NSGraphicsContext (Additions)

- (NSDictionary *) attributes {
    return _attributes;
}

@end
