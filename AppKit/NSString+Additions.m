// NSString API that applications such as Xcode use.

#import <AppKit/NSPasteboard.h>
#import <AppKit/NSAttributedString.h>
#import <AppKit/NSColor.h>
#import <AppKit/NSImage.h>
#import <AppKit/NSSound.h>
#import <Foundation/NSItemProvider.h>
#import <Foundation/NSString.h>
#import <Foundation/NSURL.h>
#import <objc/runtime.h>

static NSString *const DarlingUTF8PlainTextType = @"public.utf8-plain-text";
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

@implementation NSString (Additions)

+ (instancetype)objectWithItemProviderData:(NSData *)data
                             typeIdentifier:(NSString *)typeIdentifier
                                      error:(NSError **)error {
    if (error != NULL)
        *error = nil;
    if (![typeIdentifier isEqualToString: DarlingUTF8PlainTextType] || data == nil) {
        DarlingSetItemProviderReadError(error, @"The item provider data is not UTF-8 plain text.");
        return nil;
    }

    NSString *string = [[NSString alloc] initWithData: data
                                             encoding: NSUTF8StringEncoding];
    if (string == nil) {
        DarlingSetItemProviderReadError(error, @"The item provider data is not valid UTF-8.");
        return nil;
    }
    return [string autorelease];
}

+ (NSArray<NSString *> *)readableTypeIdentifiersForItemProvider {
    return [NSArray arrayWithObject: DarlingUTF8PlainTextType];
}

@end
