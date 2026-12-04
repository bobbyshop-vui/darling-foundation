#import <Foundation/Foundation.h>
#import <Foundation/NSByteCountFormatter.h>
#import <Foundation/NSZone.h>
#import <objc/runtime.h>
#include <stdarg.h>
#include <stdlib.h>
#include <string.h>

void *NSAllocateCollectable(NSUInteger size, NSUInteger options)
{
	(void)options;
	return calloc(1, size ? size : 1);
}

BOOL NSBOOLFromString(NSString *string)
{
	return [string boolValue];
}

int NSExtensionMain(int argc, const char *argv[])
{
	(void)argc;
	(void)argv;
	return 0;
}

NSUInteger NSHashCString(const char *string)
{
	if (!string) return 0;
	NSUInteger hash = (NSUInteger)5381;
	for (const unsigned char *p = (const unsigned char *)string; *p; ++p)
		hash = ((hash << 5) + hash) ^ *p;
	return hash;
}

NSZone *NSMallocZone(void)
{
	return NSDefaultMallocZone();
}

void NSRequestConcreteImplementation(Class cls, SEL selector)
{
	const char *className = cls ? class_getName(cls) : "<unknown class>";
	const char *selectorName = selector ? sel_getName(selector) : "<unknown selector>";
	[NSException raise:NSInvalidArgumentException
			format:@"%s %s requires a subclass implementation", className, selectorName];
}

NSString *NSStringFromBOOL(BOOL value)
{
	return value ? @"YES" : @"NO";
}

NSStringEncoding _NSDefaultFileSystemEncoding(void)
{
	return NSUTF8StringEncoding;
}

id _NSConvertToASCIIorUnicode2(void)
{
	return nil;
}

NSError *_NSErrorWithFilePathAndErrno(id path, int errorNumber)
{
	NSString *pathKey = [path isKindOfClass:[NSURL class]] ? NSURLErrorKey : NSFilePathErrorKey;
	NSString *reason = [NSString stringWithFormat:@"%s", strerror(errorNumber)];
	NSError *underlying = [NSError errorWithDomain:NSPOSIXErrorDomain
											   code:errorNumber
											 userInfo:@{NSLocalizedDescriptionKey: reason}];
	NSMutableDictionary *info = [NSMutableDictionary dictionaryWithObject:underlying
													 forKey:NSUnderlyingErrorKey];
	if (path) [info setObject:path forKey:pathKey];
	return [NSError errorWithDomain:NSPOSIXErrorDomain code:errorNumber userInfo:info];
}
