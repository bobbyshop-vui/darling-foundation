// NSCalendar API that applications such as Xcode use.

#import <Foundation/NSCalendar+XcodeAdditions.h>
#import <Foundation/NSArray.h>
#import <Foundation/NSDate.h>
#import <Foundation/NSDateFormatter.h>
#import <Foundation/NSLocale.h>
#import <Foundation/NSTimeZone.h>
#import <limits.h>
#import <math.h>
#import <Foundation/NSAppleEventDescriptor.h>
#import <Foundation/NSCalendar.h>
#import <Foundation/NSCharacterSet.h>
#import <Foundation/NSData.h>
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
#import <Foundation/NSDictionary.h>
#import <Foundation/NSHTTPCookieStorage.h>
#import <Foundation/NSURLCache.h>
#import <Foundation/NSURLCredentialStorage.h>
#import <objc/runtime.h>
#include <unistd.h>
#include <string.h>
#import <objc/runtime.h>

static NSCalendar *XCCopyCalendar(NSCalendar *source, NSZone *zone)
{
    NSCalendarIdentifier identifier = [source calendarIdentifier];
    if (identifier == nil) {
        return [source retain];
    }

    NSCalendar *copy = [[NSCalendar allocWithZone:zone] initWithCalendarIdentifier:identifier];
    if (copy != nil) {
        [copy setLocale:[source locale]];
        [copy setTimeZone:[source timeZone]];
        [copy setFirstWeekday:[source firstWeekday]];
        [copy setMinimumDaysInFirstWeek:[source minimumDaysInFirstWeek]];
    }
    return copy;
}

@implementation NSCalendar (Additions)

- (id)copyWithZone:(NSZone *)zone
{
    return XCCopyCalendar(self, zone);
}

- (id)mutableCopyWithZone:(NSZone *)zone
{
    return XCCopyCalendar(self, zone);
}

@end
