// NSEvent API that applications such as Xcode use.

#import <AppKit/NSApplication.h>
#import <AppKit/NSEvent.h>
#import <AppKit/NSFontCollection.h>
#import <AppKit/NSLayoutConstraint.h>
#import <AppKit/NSMovie.h>
#import <AppKit/NSPrinter.h>
#import <AppKit/NSSlider.h>
#import <AppKit/NSSplitViewItem.h>
#import <AppKit/NSTextAttachment.h>
#import <AppKit/NSTextBlock.h>
#import <AppKit/NSTextList.h>
#import <AppKit/NSTrackingArea.h>
#import <Foundation/NSData.h>
#import <Foundation/NSCoder.h>
#import <Foundation/NSGeometry.h>
#import <Foundation/NSValue.h>
#import <objc/runtime.h>
#import <string.h>
#import <objc/runtime.h>

static NSEvent *XcodeEventWithState(NSEventType type, NSPoint location,
                                    NSEventModifierFlags flags,
                                    NSTimeInterval timestamp,
                                    NSInteger windowNumber,
                                    NSString *characters,
                                    unsigned short keyCode)
{
    NSEvent *event = nil;

    if (type == NSEventTypeKeyDown || type == NSEventTypeKeyUp) {
        event = [NSEvent keyEventWithType:type
                                 location:location
                            modifierFlags:flags
                                timestamp:timestamp
                             windowNumber:windowNumber
                                  context:nil
                               characters:characters
              charactersIgnoringModifiers:characters
                                isARepeat:NO
                                  keyCode:keyCode];
    } else {
        switch (type) {
        case NSEventTypeLeftMouseDown:
        case NSEventTypeLeftMouseUp:
        case NSEventTypeRightMouseDown:
        case NSEventTypeRightMouseUp:
        case NSEventTypeMouseMoved:
        case NSEventTypeLeftMouseDragged:
        case NSEventTypeRightMouseDragged:
        case NSEventTypeMouseEntered:
        case NSEventTypeMouseExited:
        case NSEventTypeScrollWheel:
            event = [NSEvent mouseEventWithType:type
                                       location:location
                                  modifierFlags:flags
                                      timestamp:timestamp
                                   windowNumber:windowNumber
                                        context:nil
                                    eventNumber:0
                                     clickCount:0
                                       pressure:0.0];
            break;
        default:
            event = [NSEvent otherEventWithType:type
                                       location:location
                                  modifierFlags:flags
                                      timestamp:timestamp
                                   windowNumber:windowNumber
                                        context:nil
                                        subtype:0
                                          data1:0
                                          data2:0];
            break;
        }
    }

    if (event == nil)
        return nil;

    // Some existing event factories resolve the window number through NSApp
    // and the key event factory currently assigns a fresh timestamp.
    [event _xcodeSetCodingStateWithType:type
                               location:location
                          modifierFlags:flags
                              timestamp:timestamp
                           windowNumber:windowNumber];
    return [event retain];
}

@implementation NSEvent (Additions)

- (void)_xcodeSetCodingStateWithType:(NSEventType)type
                            location:(NSPoint)location
                       modifierFlags:(NSEventModifierFlags)flags
                           timestamp:(NSTimeInterval)timestamp
                        windowNumber:(NSInteger)windowNumber
{
    _type = type;
    _locationInWindow = location;
    _modifierFlags = flags;
    _timestamp = timestamp;
    _windowNumber = windowNumber;
}

- (id)copyWithZone:(NSZone *)zone
{
    return XcodeEventWithState([self type], [self locationInWindow],
                               [self modifierFlags], [self timestamp],
                               [self windowNumber], [self characters],
                               [self keyCode]);
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeInteger:(NSInteger)[self type] forKey:@"NSEventType"];
    [coder encodePoint:[self locationInWindow] forKey:@"NSEventLocation"];
    [coder encodeInteger:(NSInteger)[self modifierFlags]
                  forKey:@"NSEventModifierFlags"];
    [coder encodeDouble:[self timestamp] forKey:@"NSEventTimestamp"];
    [coder encodeInteger:[self windowNumber] forKey:@"NSEventWindowNumber"];
    [coder encodeObject:[self characters] forKey:@"NSEventCharacters"];
    [coder encodeInteger:[self keyCode] forKey:@"NSEventKeyCode"];
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    NSEventType type = (NSEventType)[coder decodeIntegerForKey:@"NSEventType"];
    NSPoint location = [coder decodePointForKey:@"NSEventLocation"];
    NSEventModifierFlags flags =
            (NSEventModifierFlags)[coder decodeIntegerForKey:@"NSEventModifierFlags"];
    NSTimeInterval timestamp = [coder decodeDoubleForKey:@"NSEventTimestamp"];
    NSInteger windowNumber = [coder decodeIntegerForKey:@"NSEventWindowNumber"];
    NSString *characters = [coder decodeObjectForKey:@"NSEventCharacters"];
    unsigned short keyCode =
            (unsigned short)[coder decodeIntegerForKey:@"NSEventKeyCode"];
    NSEvent *decoded = XcodeEventWithState(type, location, flags, timestamp,
                                           windowNumber, characters, keyCode);

    [self release];
    return decoded;
}

@end
