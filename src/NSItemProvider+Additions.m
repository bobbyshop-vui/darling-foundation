// NSItemProvider API that applications such as Xcode use.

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
#import <Foundation/NSProgress.h>
#import <Block.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSItemProviderAdditions : NSObject {
@public
    NSMutableArray * _representations;
}
@end

@implementation _NSItemProviderAdditions

- (void)dealloc
{
    [_representations release];
    [super dealloc];
}

@end

static _NSItemProviderAdditions *_NSItemProviderAdditionsOf(NSItemProvider *object)
{
    static char key;
    _NSItemProviderAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSItemProviderAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _representations (_NSItemProviderAdditionsOf(self)->_representations)

@implementation NSItemProvider (Additions)

- (NSRect)containerFrame
{
    return NSZeroRect;
}

- (NSRect)sourceFrame
{
    return NSZeroRect;
}

@end
