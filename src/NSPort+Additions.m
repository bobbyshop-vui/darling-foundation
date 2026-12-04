// NSPort API that applications such as Xcode use.

#import <Foundation/NSAppleEventDescriptor.h>
#import <Foundation/NSCalendar.h>
#import <Foundation/NSCharacterSet.h>
#import <Foundation/NSData.h>
#import <Foundation/NSDate.h>
#import <Foundation/NSError.h>
#import <Foundation/NSItemProvider.h>
#import <Foundation/NSMeasurement.h>
#import <Foundation/NSPort.h>
#import <Foundation/NSRegularExpression.h>
#import <Foundation/NSScanner.h>
#import <Foundation/NSURLSession.h>
#import <Foundation/NSUnit.h>
#import <Foundation/NSDimension.h>
#import <Foundation/NSUnitConverter.h>
#import <Foundation/NSString.h>
#import <Foundation/NSArray.h>
#import <Foundation/NSDictionary.h>
#import <Foundation/NSLocale.h>
#import <Foundation/NSTimeZone.h>
#import <Foundation/NSHTTPCookieStorage.h>
#import <Foundation/NSURLCache.h>
#import <Foundation/NSURLCredentialStorage.h>
#import <objc/runtime.h>
#include <unistd.h>
#include <string.h>
#import <objc/runtime.h>

static NSPort *XCCopyPort(NSPort *source, NSZone *zone)
{
    if ([source isKindOfClass:[NSMachPort class]]) {
        NSMachPort *machPort = (NSMachPort *)source;
        NSMachPort *copy = nil;
        if ([machPort isValid]) {
            copy = [[NSMachPort allocWithZone:zone]
                initWithMachPort:[machPort machPort] options:NSMachPortDeallocateNone];
        } else {
            copy = [[NSMachPort allocWithZone:zone] init];
            [copy invalidate];
        }
        if (copy != nil) {
            [copy setDelegate:[machPort delegate]];
        }
        return copy;
    }

    if ([source isKindOfClass:[NSSocketPort class]]) {
        NSSocketPort *socketPort = (NSSocketPort *)source;
        NSSocketNativeHandle socket = [socketPort socket];
        NSSocketPort *copy = nil;
        if (socket >= 0) {
            NSSocketNativeHandle duplicate = dup(socket);
            if (duplicate < 0) {
                return [source retain];
            }
            copy = [[NSSocketPort allocWithZone:zone]
                initWithProtocolFamily:[socketPort protocolFamily]
                             socketType:[socketPort socketType]
                               protocol:[socketPort protocol]
                                 socket:duplicate];
            if (copy == nil) {
                close(duplicate);
            }
        } else if ([socketPort address] != nil) {
            copy = [[NSSocketPort allocWithZone:zone]
                initRemoteWithProtocolFamily:[socketPort protocolFamily]
                                  socketType:[socketPort socketType]
                                    protocol:[socketPort protocol]
                                     address:[socketPort address]];
        } else {
            return [source retain];
        }
        [copy setDelegate:[socketPort delegate]];
        return copy;
    }

    /* A message port is an endpoint identity; its peer/name is not publicly readable. */
    return [source retain];
}

@implementation NSPort (Additions)

- (id)copyWithZone:(NSZone *)zone
{
    return XCCopyPort(self, zone);
}

- (id)mutableCopyWithZone:(NSZone *)zone
{
    return XCCopyPort(self, zone);
}

@end
