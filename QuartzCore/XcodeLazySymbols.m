#include <QuartzCore/CATransform3D.h>

#include <math.h>
#include <stdint.h>
#include <string.h>

/* Render-server debug controls have no window-server backend in Darling. */
void CARenderServerClearDebugOptions(int port)
{
	(void) port;
}

int CARenderServerGetDebugOption(int port, int option)
{
	(void) port;
	(void) option;
	return 0;
}

uint64_t CARenderServerGetFrameCounter(int port)
{
	(void) port;
	return 0;
}

void CARenderServerSetDebugOption(int port, int option, int value)
{
	(void) port;
	(void) option;
	(void) value;
}

bool CATransform3DIsAffine(CATransform3D t)
{
	return t.m13 == 0 && t.m14 == 0 && t.m23 == 0 && t.m24 == 0 &&
	       t.m31 == 0 && t.m32 == 0 && t.m33 == 1 && t.m34 == 0 &&
	       t.m43 == 0 && t.m44 == 1;
}

