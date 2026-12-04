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

COREGRAPHICS_EXPORT CGError
CGSFindWindowAndOwner(CGSConnectionID connection,
                      CGWindowID startWindow,
                      int orderingOperation,
                      bool isDragging,
                      const CGPoint *screenPoint,
                      CGPoint *windowPoint,
                      CGWindowID *foundWindow,
                      CGSConnectionID *foundConnection)
{
    (void)connection;
    (void)startWindow;
    (void)orderingOperation;
    (void)isDragging;
    (void)screenPoint;
    if (windowPoint != NULL)
        *windowPoint = CGPointZero;
    if (foundWindow != NULL)
        *foundWindow = 0;
    if (foundConnection != NULL)
        *foundConnection = 0;
    return kCGErrorFailure;
}

COREGRAPHICS_EXPORT CGError
CGSGetCurrentCursorLocation(CGSConnectionID connection, CGPoint *location)
{
    (void)connection;
    if (location != NULL)
        *location = CGPointZero;
    return location != NULL ? kCGErrorSuccess : kCGErrorIllegalArgument;
}

COREGRAPHICS_EXPORT int CGSInputButtonState(int button)
{
    (void)button;
    return 0;
}

COREGRAPHICS_EXPORT CGError CGSSessionReleaseSessionID(int sessionID)
{
    (void)sessionID;
    return kCGErrorSuccess;
}

COREGRAPHICS_EXPORT CGError
CGSSetWindowBackgroundBlurRadius(CGSConnectionID connection,
                                 CGWindowID window,
                                 int radius)
{
    (void)connection;
    (void)window;
    (void)radius;
    return kCGErrorSuccess;
}
