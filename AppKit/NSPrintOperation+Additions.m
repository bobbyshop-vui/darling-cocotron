// NSPrintOperation API that applications such as Xcode use.

#import <AppKit/NSDisplay.h>
#import <AppKit/NSGraphicsContext.h>
#import <AppKit/NSPanel.h>
#import <AppKit/NSPrintInfo.h>
#import <AppKit/NSPrintOperation.h>
#import <AppKit/NSPrintPanel.h>
#import <AppKit/NSView.h>
#import "NSPrintProgressPanelController.h"
#import <objc/runtime.h>

@implementation NSPrintOperation (Additions)

- (NSView *) accessoryView {
    return _accessoryView;
}

- (void) setPrintInfo: (NSPrintInfo *) printInfo {
    printInfo = [printInfo retain];
    [_printInfo release];
    _printInfo = printInfo;
}

@end
