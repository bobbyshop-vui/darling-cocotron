// NSWorkspace API that applications such as Xcode use.

#import <AppKit/NSRaise.h>
#import <AppKit/NSWorkspace.h>
#import <Foundation/Foundation.h>
#import <AppKit/NSRunningApplication.h>
#include <LaunchServices/LaunchServices.h>
#import <objc/runtime.h>

enum {
    DarlingWorkspaceLaunchAndPrint = 0x00000002,
    DarlingWorkspaceLaunchNewInstance = 0x00080000
};

@implementation NSWorkspace (Additions)

- (NSRunningApplication *) _darlingLaunchBundleAtURL: (NSURL *) applicationURL
                                           arguments: (NSArray *) extraArguments
                                             options: (NSWorkspaceLaunchOptions) options
                                       configuration: (NSDictionary *) configuration
                                               error: (NSError **) error
{
    NSBundle *bundle = [NSBundle bundleWithURL: applicationURL];
    NSString *executable = [bundle executablePath];

    if (executable == nil) {
        if (error != NULL)
            *error = [NSError errorWithDomain: NSCocoaErrorDomain
                                         code: NSFileNoSuchFileError
                                     userInfo: nil];
        return nil;
    }

    if (!(options & DarlingWorkspaceLaunchNewInstance)) {
        NSString *identifier = [bundle bundleIdentifier];
        if (identifier != nil) {
            NSArray *running = [NSRunningApplication
                    runningApplicationsWithBundleIdentifier: identifier];
            if ([running count] > 0)
                return [running objectAtIndex: 0];
        }
    }

    NSMutableArray *arguments = [NSMutableArray array];
    NSArray *configArguments =
            [configuration objectForKey: NSWorkspaceLaunchConfigurationArguments];
    if ([configArguments isKindOfClass: [NSArray class]])
        [arguments addObjectsFromArray: configArguments];
    if (extraArguments != nil)
        [arguments addObjectsFromArray: extraArguments];

    NSTask *task = [[[NSTask alloc] init] autorelease];
    [task setLaunchPath: executable];
    [task setArguments: arguments];

    NSDictionary *configEnvironment =
            [configuration objectForKey: NSWorkspaceLaunchConfigurationEnvironment];
    if ([configEnvironment isKindOfClass: [NSDictionary class]]) {
        NSMutableDictionary *environment = [[[[NSProcessInfo processInfo]
                environment] mutableCopy] autorelease];
        [environment addEntriesFromDictionary: configEnvironment];
        [task setEnvironment: environment];
    }

    @try {
        [task launch];
    } @catch (NSException *exception) {
        if (error != NULL)
            *error = [NSError errorWithDomain: NSCocoaErrorDomain
                                         code: NSFileReadUnknownError
                                     userInfo: nil];
        return nil;
    }

    return [NSRunningApplication
            runningApplicationWithProcessIdentifier: [task processIdentifier]];
}

- (NSRunningApplication *) launchApplicationAtURL: (NSURL *) url
                                          options: (NSWorkspaceLaunchOptions) options
                                    configuration: (NSDictionary *) configuration
                                            error: (NSError **) error
{
    return [self _darlingLaunchBundleAtURL: url
                                 arguments: nil
                                   options: options
                             configuration: configuration
                                     error: error];
}

@end
