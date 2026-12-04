/*
 This file is part of Darling.

 Copyright (C) 2026 Darling Developers

 Darling is free software: you can redistribute it and/or modify
 it under the terms of the GNU General Public License as published by
 the Free Software Foundation, either version 3 of the License, or
 (at your option) any later version.

 Darling is distributed in the hope that it will be useful,
 but WITHOUT ANY WARRANTY; without even the implied warranty of
 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 GNU General Public License for more details.

 You should have received a copy of the GNU General Public License
 along with Darling.  If not, see <http://www.gnu.org/licenses/>.
*/

/*
 * AppKit classes that Xcode 10.0 requires but that Cocotron's AppKit does not
 * implement yet.
 *
 * These are not merely "nice to have": a client binary refers to every
 * `_OBJC_CLASS_$_<Name>` symbol through a non-lazy bind, so if AppKit does not
 * export the class then dyld refuses to load the client image at all with
 *
 *     Symbol not found: _OBJC_CLASS_$_<Name>
 *     Expected in: /System/Library/Frameworks/AppKit.framework/.../AppKit
 *
 * That is exactly what stopped Xcode's IDESourceEditor plug-in from loading
 * (NSImmediateActionGestureRecognizer) and what would block SourceEditor,
 * SceneKit and IDEModelEditor next (the remaining classes below).
 *
 * The classes are deliberately minimal stubs: the goal is to let the client
 * image bind and run, with unimplemented selectors being forwarded and logged
 * rather than causing an unrecognized-selector crash.
 */

#import <AppKit/AppKitExport.h>
#import <AppKit/NSBitmapImageRep.h>
#import <AppKit/NSDraggingItem.h>
#import <AppKit/NSImage.h>
#import <AppKit/NSPanel.h>
#import <AppKit/NSPasteboard.h>
#import <Foundation/Foundation.h>

#define DARLING_APPKIT_STUB_BODIES(className)                                  \
	- (NSMethodSignature *)methodSignatureForSelector:(SEL)aSelector           \
	{                                                                          \
		return [NSMethodSignature signatureWithObjCTypes: "v@:"];              \
	}                                                                          \
	- (void)forwardInvocation:(NSInvocation *)anInvocation                     \
	{                                                                          \
		NSLog(@"Stub called: %@ in %@",                                        \
			NSStringFromSelector([anInvocation selector]), [self class]);      \
	}

/* An image representation backed by a CGImage. */
/* Owns a drag operation's lifecycle. */
/* The object model behind NSPathControl. */
@interface NSPathControlItem : NSObject {
    NSAttributedString *_darlingAttributedTitle;
    NSImage *_darlingImage;
    NSURL *_darlingURL;
}
- (NSString *) title;
- (void) setTitle: (NSString *) title;
- (NSAttributedString *) attributedTitle;
- (void) setAttributedTitle: (NSAttributedString *) attributedTitle;
- (NSImage *) image;
- (void) setImage: (NSImage *) image;
- (NSURL *) URL;
@end

@implementation NSPathControlItem
DARLING_APPKIT_STUB_BODIES(NSPathControlItem)

- (void) dealloc {
    [_darlingAttributedTitle release];
    [_darlingImage release];
    [_darlingURL release];
    [super dealloc];
}

- (NSString *) title {
    NSString *string = [_darlingAttributedTitle string];
    return string != nil ? string : @"";
}

- (void) setTitle: (NSString *) title {
    NSAttributedString *attributed = [[NSAttributedString alloc]
            initWithString: title != nil ? title : @""];
    [_darlingAttributedTitle release];
    _darlingAttributedTitle = attributed;
}

- (NSAttributedString *) attributedTitle {
    return _darlingAttributedTitle != nil
            ? _darlingAttributedTitle
            : [[[NSAttributedString alloc] initWithString: @""] autorelease];
}

- (void) setAttributedTitle: (NSAttributedString *) attributedTitle {
    NSAttributedString *copy = [attributedTitle copy];
    [_darlingAttributedTitle release];
    _darlingAttributedTitle = copy;
}

- (NSImage *) image {
    return _darlingImage;
}

- (void) setImage: (NSImage *) image {
    [image retain];
    [_darlingImage release];
    _darlingImage = image;
}

- (NSURL *) URL {
    return _darlingURL;
}

@end

/* The floating window used to host tooltips. */
@interface NSToolTipPanel : NSPanel
@end

@implementation NSToolTipPanel
DARLING_APPKIT_STUB_BODIES(NSToolTipPanel)
@end

/*
 * Constants that Xcode 10 binds non-lazily out of AppKit.  Note that
 * NSSliderAccessoryWidthWide is a CGFloat on real macOS, not an NSString, so it
 * must not be lumped in with the binding-option strings above.
 */

NSString *const NSContentArrayForMultipleSelectionBinding = @"NSContentArrayForMultipleSelection";
NSString *const NSGlyphInfoAttributeName = @"NSGlyphInfo";
NSString *const NSImageNameAudioOutputVolumeHighTemplate = @"NSAudioOutputVolumeHighTemplate";
NSString *const NSMaxValueBinding = @"NSMaxValue";
NSString *const NSMinValueBinding = @"NSMinValue";
NSString *const NSSelectionIndexPathsBinding = @"NSSelectionIndexPaths";
NSString *const NSSortDescriptorsBinding = @"NSSortDescriptors";

/* A width, not a string: on real macOS this is `const CGFloat`. */
const CGFloat NSSliderAccessoryWidthWide = 24.0;
