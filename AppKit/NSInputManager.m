#import <AppKit/NSInputManager.h>
#import <AppKit/NSImage.h>
#import <Foundation/NSString.h>

@implementation NSInputManager

+ (NSInputManager *) currentInputManager {
    return nil;
}

- (void) markedTextAbandoned: (id) client {
}

- (void) markedTextSelectionChanged: (NSRange) newSelection client: (id) client {
}

- (BOOL) wantsToHandleMouseEvents {
    return NO;
}

- (BOOL) handleMouseEvent: (NSEvent *) event {
    return NO;
}

@end
