// NSTabViewItem API that applications such as Xcode use.

#import <AppKit/NSAttributedString.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSFont.h>
#import <AppKit/NSRaise.h>
#import <AppKit/NSStringDrawer.h>
#import <AppKit/NSStringDrawing.h>
#import <AppKit/NSTabView.h>
#import <AppKit/NSTabViewItem.h>
#import <AppKit/NSImage.h>
#import <AppKit/NSViewController.h>
#import <AppKit/NSView.h>
#import <Foundation/NSKeyedArchiver.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSTabViewItemAdditions : NSObject {
@public
    NSImage * _tabItemImage;
    NSString * _tabItemToolTip;
}
@end

@implementation _NSTabViewItemAdditions

- (void)dealloc
{
    [_tabItemImage release];
    [_tabItemToolTip release];
    [super dealloc];
}

@end

static _NSTabViewItemAdditions *_NSTabViewItemAdditionsOf(NSTabViewItem *object)
{
    static char key;
    _NSTabViewItemAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSTabViewItemAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _tabItemImage (_NSTabViewItemAdditionsOf(self)->_tabItemImage)
#define _tabItemToolTip (_NSTabViewItemAdditionsOf(self)->_tabItemToolTip)

@implementation NSTabViewItem (Additions)

- (NSImage *) image {
    return _tabItemImage;
}

- (void) setImage: (NSImage *) image {
    image = [image retain];
    [_tabItemImage release];
    _tabItemImage = image;
    [_tabView setNeedsDisplay: YES];
}

- (void) setToolTip: (NSString *) toolTip {
    toolTip = [toolTip copy];
    [_tabItemToolTip release];
    _tabItemToolTip = toolTip;
}

- (NSString *) toolTip {
    return _tabItemToolTip;
}

@end
