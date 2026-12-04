/*
 * Safe CoreGraphics Services exports used by lazily-bound Xcode clients.
 * Darling's CoreGraphics implementation has no WindowServer or display
 * capture backend, so these calls return initialized empty state rather than
 * attempting to contact an unavailable service.
 */

#import <CoreFoundation/CoreFoundation.h>
#import <CoreGraphics/CGAffineTransform.h>
#import <CoreGraphics/CGColorSpace.h>
#import <CoreGraphics/CGDirectDisplay.h>
#import <CoreGraphics/CGError.h>
#import <CoreGraphics/CGImage.h>
#import <CoreGraphics/CoreGraphicsExport.h>
#import <CoreGraphics/CoreGraphicsPrivate.h>

#include <stdint.h>

typedef struct CGDisplayStream *CGDisplayStreamRef;

/* Public declarations found in the macOS SDK's CGDirectDisplay.h and
 * CGDisplayStream.h. */
COREGRAPHICS_EXPORT CGImageRef CGDisplayCreateImage(CGDirectDisplayID displayID);
COREGRAPHICS_EXPORT CGError CGDisplayStreamStart(CGDisplayStreamRef displayStream);
COREGRAPHICS_EXPORT CGError CGDisplayStreamStop(CGDisplayStreamRef displayStream);

/* CGS private interfaces are not declared in the SDK headers. */
COREGRAPHICS_EXPORT CGColorSpaceRef
CGSCopyDisplayColorSpace(CGDirectDisplayID displayID)
{
    (void)displayID;
    return NULL;
}

const CFStringRef kCGSSessionIDKey = CFSTR("kCGSSessionIDKey");
const CFStringRef kCGSSessionUserIDKey = CFSTR("kCGSSessionUserIDKey");
