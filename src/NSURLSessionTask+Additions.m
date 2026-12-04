// NSURLSessionTask API that applications such as Xcode use.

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
#import <Foundation/NSNumber.h>
#import <Foundation/NSProgress.h>
#import <objc/runtime.h>

static const void *XCProgressKey = &XCProgressKey;

@implementation NSURLSessionTask (Additions)

- (NSProgress *)progress
{
    @synchronized (self) {
        NSProgress *progress = objc_getAssociatedObject(self, XCProgressKey);
        if (progress == nil) {
            progress = [NSProgress progressWithTotalUnitCount:-1];
            objc_setAssociatedObject(self, XCProgressKey, progress, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        }
        int64_t expected = [self countOfBytesExpectedToReceive];
        if (expected > 0) {
            [progress setTotalUnitCount:expected];
        }
        int64_t received = [self countOfBytesReceived];
        if (received >= 0) {
            [progress setCompletedUnitCount:received];
        }
        return progress;
    }
}

@end
