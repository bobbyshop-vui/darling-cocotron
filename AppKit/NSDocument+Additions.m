// NSDocument API that applications such as Xcode use.

#import "NSKeyValueBinding/NSObject+BindingSupport.h"
#import <AppKit/NSApplication.h>
#import <AppKit/NSDocument.h>
#import <AppKit/NSDocumentController.h>
#import <AppKit/NSFileWrapper.h>
#import <AppKit/NSMenuItem.h>
#import <AppKit/NSPageLayout.h>
#import <AppKit/NSPrintInfo.h>
#import <AppKit/NSPrintOperation.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSSavePanel.h>
#import <AppKit/NSWindowController.h>
#import <objc/runtime.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSDocumentAdditions : NSObject {
@public
    BOOL _locked;
}
@end

@implementation _NSDocumentAdditions
@end

static _NSDocumentAdditions *_NSDocumentAdditionsOf(NSDocument *object)
{
    static char key;
    _NSDocumentAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSDocumentAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _locked (_NSDocumentAdditionsOf(self)->_locked)

@implementation NSDocument (Additions)

- (id) changeCountTokenForSaveOperation: (NSSaveOperationType) saveOperation {
    return [NSNumber numberWithInt: _changeCount];
}

- (BOOL) hasRecentChanges {
    return _changeCount != 0;
}

- (BOOL) isLocked {
    return _locked;
}

- (void) updateChangeCountWithToken: (id) changeCountToken
                   forSaveOperation: (NSSaveOperationType) saveOperation
{
    // Saving to a different place or autosaving elsewhere does not change
    // whether the document's own file is up to date.
    if (saveOperation == NSSaveToOperation ||
        saveOperation == NSAutosaveElsewhereOperation ||
        saveOperation == NSAutosaveAsOperation) {
        [self scheduleAutosaving];
        return;
    }

    int saved = [changeCountToken respondsToSelector: @selector(intValue)]
                        ? [changeCountToken intValue]
                        : _changeCount;

    if (saved == _changeCount) {
        [self updateChangeCount: NSChangeCleared];
    } else {
        // Changes were made while the save was in progress.
        _changeCount -= saved;
        BOOL edited = [self isDocumentEdited];
        for (NSWindowController *controller in _windowControllers)
            [controller setDocumentEdited: edited];
    }
    [self scheduleAutosaving];
}

@end
