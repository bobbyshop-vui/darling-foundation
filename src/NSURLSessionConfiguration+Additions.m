// NSURLSessionConfiguration API that applications such as Xcode use.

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

static NSURLSessionConfiguration *XCCopySessionConfiguration(NSURLSessionConfiguration *source,
                                                              NSZone *zone)
{
    NSURLSessionConfiguration *copy = nil;
    NSString *identifier = [source identifier];
    if (identifier != nil &&
        [NSURLSessionConfiguration respondsToSelector:@selector(backgroundSessionConfigurationWithIdentifier:)]) {
        copy = [[NSURLSessionConfiguration backgroundSessionConfigurationWithIdentifier:identifier] retain];
    }
    if (copy == nil && identifier != nil &&
        [NSURLSessionConfiguration respondsToSelector:@selector(backgroundSessionConfiguration:)]) {
        copy = [[NSURLSessionConfiguration backgroundSessionConfiguration:identifier] retain];
    }
    if (copy == nil) {
        copy = [[NSURLSessionConfiguration allocWithZone:zone] init];
    }
    if (copy == nil) {
        return nil;
    }

    copy.requestCachePolicy = source.requestCachePolicy;
    copy.timeoutIntervalForRequest = source.timeoutIntervalForRequest;
    copy.timeoutIntervalForResource = source.timeoutIntervalForResource;
    copy.networkServiceType = source.networkServiceType;
    copy.allowsCellularAccess = source.allowsCellularAccess;
    copy.discretionary = source.discretionary;
    copy.connectionProxyDictionary = source.connectionProxyDictionary;
    copy.TLSMinimumSupportedProtocol = source.TLSMinimumSupportedProtocol;
    copy.TLSMaximumSupportedProtocol = source.TLSMaximumSupportedProtocol;
    copy.HTTPShouldUsePipelining = source.HTTPShouldUsePipelining;
    copy.HTTPShouldSetCookies = source.HTTPShouldSetCookies;
    copy.HTTPCookieAcceptPolicy = source.HTTPCookieAcceptPolicy;
    copy.HTTPAdditionalHeaders = source.HTTPAdditionalHeaders;
    copy.HTTPMaximumConnectionsPerHost = source.HTTPMaximumConnectionsPerHost;
    copy.HTTPCookieStorage = source.HTTPCookieStorage;
    copy.URLCredentialStorage = source.URLCredentialStorage;
    copy.URLCache = source.URLCache;
    copy.protocolClasses = source.protocolClasses;

    if ([source respondsToSelector:@selector(sessionSendsLaunchEvents)] &&
        [copy respondsToSelector:@selector(setSessionSendsLaunchEvents:)]) {
        copy.sessionSendsLaunchEvents = source.sessionSendsLaunchEvents;
    }
    if ([source respondsToSelector:@selector(waitsForConnectivity)] &&
        [copy respondsToSelector:@selector(setWaitsForConnectivity:)]) {
        [copy setWaitsForConnectivity:[source waitsForConnectivity]];
    }
    if ([source respondsToSelector:@selector(sharedContainerIdentifier)] &&
        [copy respondsToSelector:@selector(setSharedContainerIdentifier:)]) {
        [copy setSharedContainerIdentifier:[source sharedContainerIdentifier]];
    }
    if ([source respondsToSelector:@selector(shouldUseExtendedBackgroundIdleMode)] &&
        [copy respondsToSelector:@selector(setShouldUseExtendedBackgroundIdleMode:)]) {
        [copy setShouldUseExtendedBackgroundIdleMode:[source shouldUseExtendedBackgroundIdleMode]];
    }
    return copy;
}

@implementation NSURLSessionConfiguration (Additions)

- (id)copyWithZone:(NSZone *)zone
{
    return XCCopySessionConfiguration(self, zone);
}

- (id)mutableCopyWithZone:(NSZone *)zone
{
    return XCCopySessionConfiguration(self, zone);
}

@end
