// NSURL API that applications such as Xcode use.

#import <AppKit/NSPasteboard.h>
#import <AppKit/NSAttributedString.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSImage.h>
#import <AppKit/NSSound.h>
#import <Foundation/NSItemProvider.h>
#import <Foundation/NSString.h>
#import <Foundation/NSURL.h>
#import <Foundation/NSFileManager.h>
#import <CoreFoundation/CoreFoundation.h>
#import <objc/runtime.h>
#import <objc/runtime.h>

static const char NSURLXcodePropertiesKey;
static NSString *const DarlingItemProviderErrorDomain = @"NSItemProviderErrorDomain";

static void DarlingSetItemProviderReadError(NSError **error,
                                            NSString *description) {
    if (error == NULL)
        return;

    NSDictionary *userInfo = [NSDictionary dictionaryWithObject: description
                                                          forKey: NSLocalizedDescriptionKey];
    *error = [NSError errorWithDomain: DarlingItemProviderErrorDomain
                                 code: -1100 /* NSItemProviderUnexpectedValueClassError */
                             userInfo: userInfo];
}

@implementation NSURL (Additions)

+ (instancetype)objectWithItemProviderData:(NSData *)data
                             typeIdentifier:(NSString *)typeIdentifier
                                      error:(NSError **)error {
    if (error != NULL)
        *error = nil;
    BOOL fileURLType = [typeIdentifier isEqualToString: @"public.file-url"];
    if ((!fileURLType && ![typeIdentifier isEqualToString: @"public.url"]) ||
        data == nil) {
        DarlingSetItemProviderReadError(error, @"The item provider data is not a URL.");
        return nil;
    }

    NSString *urlString = [[[NSString alloc] initWithData: data
                                                encoding: NSUTF8StringEncoding] autorelease];
    NSURL *url = urlString == nil ? nil : [NSURL URLWithString: urlString];
    if (url == nil || (fileURLType && ![url isFileURL])) {
        DarlingSetItemProviderReadError(error, @"The item provider data is not a valid URL.");
        return nil;
    }
    return url;
}

+ (NSArray<NSString *> *)readableTypeIdentifiersForItemProvider {
    return [NSArray arrayWithObjects: @"public.file-url", @"public.url", nil];
}

- (id) propertyForKey: (NSString *) propertyKey {
    NSDictionary *properties =
            objc_getAssociatedObject(self, &NSURLXcodePropertiesKey);
    return [[[properties objectForKey: propertyKey] retain] autorelease];
}

- (BOOL) setProperty: (id) property forKey: (NSString *) propertyKey {
    if (propertyKey == nil)
        return NO;

    @synchronized(self) {
        NSMutableDictionary *properties =
                objc_getAssociatedObject(self, &NSURLXcodePropertiesKey);
        if (properties == nil) {
            properties = [NSMutableDictionary dictionary];
            objc_setAssociatedObject(self, &NSURLXcodePropertiesKey, properties,
                                     OBJC_ASSOCIATION_RETAIN);
        }
        if (property == nil)
            [properties removeObjectForKey: propertyKey];
        else
            [properties setObject: property forKey: propertyKey];
    }
    return YES;
}

@end
