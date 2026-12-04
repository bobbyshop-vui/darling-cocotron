#import <Foundation/Foundation.h>
#import <AppKit/NSDragging.h>

@class NSPasteboard, NSImage, NSMenuItem, NSToolbarItem, NSView, NSWindow,
        NSApplication, NSScriptObjectSpecifier;

@interface NSObject (XcodeAdditions)

// Bindings
+ (void) setDefaultPlaceholder: (id) placeholder
                     forMarker: (id) marker
                   withBinding: (NSString *) binding;
+ (id) defaultPlaceholderForMarker: (id) marker
                       withBinding: (NSString *) binding;
- (Class) valueClassForBinding: (NSString *) binding;

// Legacy accessibility informal protocol
- (NSArray *) accessibilityActionNames;
- (NSString *) accessibilityActionDescription: (NSString *) action;
- (void) accessibilityPerformAction: (NSString *) action;
- (NSArray *) accessibilityAttributeNames;
- (id) accessibilityAttributeValue: (NSString *) attribute;
- (BOOL) accessibilityIsAttributeSettable: (NSString *) attribute;
- (void) accessibilitySetValue: (id) value forAttribute: (NSString *) attribute;
- (BOOL) accessibilitySetOverrideValue: (id) value
                          forAttribute: (NSString *) attribute;
- (id) accessibilityFocusedUIElement;
- (id) accessibilityHitTest: (NSPoint) point;
- (NSUInteger) accessibilityIndexOfChild: (id) child;
- (BOOL) accessibilityIsIgnored;
- (BOOL) accessibilityNotifiesWhenDestroyed;

// Scripting
- (id) newScriptingObjectOfClass: (Class) objectClass
                  forValueForKey: (NSString *) key
               withContentsValue: (id) contentsValue
                      properties: (NSDictionary *) properties;
- (NSScriptObjectSpecifier *) objectSpecifier;

// Errors / KVC
- (BOOL) attemptRecoveryFromError: (NSError *) error
                      optionIndex: (NSUInteger) recoveryOptionIndex;
- (void) attemptRecoveryFromError: (NSError *) error
                      optionIndex: (NSUInteger) recoveryOptionIndex
                         delegate: (id) delegate
               didRecoverSelector: (SEL) didRecoverSelector
                      contextInfo: (void *) contextInfo;
- (BOOL) validateValue: (id *) ioValue
                forKey: (NSString *) key
                 error: (NSError **) outError;
- (BOOL) validateValue: (id *) ioValue
            forKeyPath: (NSString *) keyPath
                 error: (NSError **) outError;
- (void) setNilValueForKey: (NSString *) key;
- (void) observeValueForKeyPath: (NSString *) keyPath
                       ofObject: (id) object
                         change: (NSDictionary *) change
                        context: (void *) context;

// NSEditor / NSEditorRegistration
- (BOOL) commitEditing;
- (void) commitEditingWithDelegate: (id) delegate
                 didCommitSelector: (SEL) didCommitSelector
                       contextInfo: (void *) contextInfo;
- (BOOL) commitEditingAndReturnError: (NSError **) error;
- (void) discardEditing;

- (void) prepareForInterfaceBuilder;

@end
