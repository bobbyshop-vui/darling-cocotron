// NSOpenGLPixelFormat API that applications such as Xcode use.

#import <AppKit/NSOpenGLPixelFormat.h>
#import <AppKit/NSRaise.h>
#import <Foundation/NSCoder.h>
#import <Foundation/NSData.h>
#import <OpenGL/OpenGL.h>
#import <string.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSOpenGLPixelFormatAdditions : NSObject {
@public
    NSData * _attributes;
}
@end

@implementation _NSOpenGLPixelFormatAdditions

- (void)dealloc
{
    [_attributes release];
    [super dealloc];
}

@end

static _NSOpenGLPixelFormatAdditions *_NSOpenGLPixelFormatAdditionsOf(NSOpenGLPixelFormat *object)
{
    static char key;
    _NSOpenGLPixelFormatAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSOpenGLPixelFormatAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _attributes (_NSOpenGLPixelFormatAdditionsOf(self)->_attributes)

@implementation NSOpenGLPixelFormat (Additions)

- (NSData *) attributes {
    return _attributes;
}

@end
