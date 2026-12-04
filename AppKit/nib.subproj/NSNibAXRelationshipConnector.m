#import "NSNibAXRelationshipConnector.h"

// Accessibility relationships (e.g. AXTitleUIElement) are not exposed, so establishing one does nothing.
@implementation NSNibAXRelationshipConnector
@end

@implementation NSNibAXAttributeConnector

- (void) encodeWithCoder: (NSCoder *) coder {
    [coder encodeObject: _destination forKey: @"AXDestinationArchiveKey"];
    [coder encodeObject: _attributeType forKey: @"AXAttributeTypeArchiveKey"];
    [coder encodeObject: _attributeValue forKey: @"AXAttributeValueArchiveKey"];
}

- (id) initWithCoder: (NSCoder *) coder {
    if ((self = [super init])) {
        if ([coder allowsKeyedCoding]) {
            _destination = [[coder decodeObjectForKey: @"AXDestinationArchiveKey"] retain];
            _attributeType = [[coder decodeObjectForKey: @"AXAttributeTypeArchiveKey"] retain];
            _attributeValue = [[coder decodeObjectForKey: @"AXAttributeValueArchiveKey"] retain];
        } else {
            // Destination, attribute type and attribute value in one group.
            [coder decodeValuesOfObjCTypes: "@@@", &_destination, &_attributeType, &_attributeValue];
        }
    }
    return self;
}

- (void) dealloc {
    [_destination release];
    [_attributeType release];
    [_attributeValue release];
    [super dealloc];
}

- destination {
    return _destination;
}

- (void) setDestination: destination {
    destination = [destination retain];
    [_destination release];
    _destination = destination;
}

- (NSString *) attributeType {
    return _attributeType;
}

- (void) setAttributeType: (NSString *) type {
    type = [type copy];
    [_attributeType release];
    _attributeType = type;
}

- attributeValue {
    return _attributeValue;
}

- (void) setAttributeValue: value {
    value = [value retain];
    [_attributeValue release];
    _attributeValue = value;
}

/* NSIBObjectData sends this to every connection when it swaps File's Owner. */
- (void) replaceObject: original withObject: replacement {
    if (_destination == original)
        [self setDestination: replacement];
    if (_attributeValue == original)
        [self setAttributeValue: replacement];
}

- (void) establishConnection {
    SEL setter = @selector(accessibilitySetOverrideValue:forAttribute:);

    if (_destination == nil || _attributeType == nil)
        return;

    /*
     * There is no accessibility server to publish to, so an object that
     * cannot take an override simply keeps its default attributes.
     */
    if ([_destination respondsToSelector: setter])
        [_destination performSelector: setter
                           withObject: _attributeValue
                           withObject: _attributeType];
}

@end
