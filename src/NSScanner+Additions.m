// NSScanner API that applications such as Xcode use.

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

static NSScanner *XCCopyScanner(NSScanner *source, NSZone *zone)
{
    NSScanner *copy = [[NSScanner allocWithZone:zone] initWithString:[source string]];
    if (copy != nil) {
        [copy setScanLocation:[source scanLocation]];
        [copy setCaseSensitive:[source caseSensitive]];
        [copy setCharactersToBeSkipped:[source charactersToBeSkipped]];
        [copy setLocale:[source locale]];
    }
    return copy;
}

@implementation NSScanner (Additions)

- (id)copyWithZone:(NSZone *)zone
{
    return XCCopyScanner(self, zone);
}

- (id)mutableCopyWithZone:(NSZone *)zone
{
    return XCCopyScanner(self, zone);
}

@end
