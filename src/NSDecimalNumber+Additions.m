// NSDecimalNumber API that applications such as Xcode use.

#import <pthread.h>
#import <Foundation/NSDecimalNumber.h>
#import <Foundation/NSString.h>
#import "NSObjectInternal.h"
#import <Foundation/NSException.h>
#import <Foundation/NSThread.h>
#import <math.h>
#import <Foundation/NSCoder.h>
#import <dispatch/dispatch.h>
#import <Foundation/NSKeyedArchiver.h>
#import <objc/runtime.h>

@implementation NSDecimalNumber (Additions)

- (NSString *)descriptionWithLocale:(id)locale
{
    if ([self isEqual:[NSDecimalNumber notANumber]])
    {
        return @"NaN";
    }
    NSDecimal decimal = [self decimalValue];
    return NSDecimalString(&decimal, locale);
}

@end
