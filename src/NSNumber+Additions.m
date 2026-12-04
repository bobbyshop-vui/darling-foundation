// NSNumber API that applications such as Xcode use.

#import <Foundation/NSDecimalNumber.h>
#import "NSValueInternal.h"
#import "NSCoderInternal.h"
#import "ForFoundationOnly.h"
#import <objc/runtime.h>

@implementation NSNumber (Additions)

- (NSString *)descriptionWithLocale:(id)locale
{
    switch (*[self objCType])
    {
        case _C_CHR:
            return [[[NSString alloc] initWithFormat:@"%i" locale:locale, (int)[self charValue]] autorelease];
        case _C_UCHR:
            return [[[NSString alloc] initWithFormat:@"%u" locale:locale, (unsigned int)[self unsignedCharValue]] autorelease];
        case _C_SHT:
            return [[[NSString alloc] initWithFormat:@"%hi" locale:locale, (int)[self shortValue]] autorelease];
        case _C_USHT:
            return [[[NSString alloc] initWithFormat:@"%hu" locale:locale, (unsigned int)[self unsignedShortValue]] autorelease];
        case _C_INT:
            return [[[NSString alloc] initWithFormat:@"%i" locale:locale, [self intValue]] autorelease];
        case _C_UINT:
            return [[[NSString alloc] initWithFormat:@"%u" locale:locale, [self unsignedIntValue]] autorelease];
        case _C_LNG:
            return [[[NSString alloc] initWithFormat:@"%li" locale:locale, [self longValue]] autorelease];
        case _C_ULNG:
            return [[[NSString alloc] initWithFormat:@"%lu" locale:locale, [self unsignedLongValue]] autorelease];
        case _C_LNG_LNG:
            return [[[NSString alloc] initWithFormat:@"%lli" locale:locale, [self longLongValue]] autorelease];
        case _C_ULNG_LNG:
            return [[[NSString alloc] initWithFormat:@"%llu" locale:locale, [self unsignedLongLongValue]] autorelease];
        case _C_FLT:
            return [[[NSString alloc] initWithFormat:@"%0.7g" locale:locale, (double)[self floatValue]] autorelease];
        case _C_DBL:
            return [[[NSString alloc] initWithFormat:@"%0.16g" locale:locale, [self doubleValue]] autorelease];
        case _C_BOOL:
            return [[[NSString alloc] initWithFormat:@"%i" locale:locale, (int)[self boolValue]] autorelease];
        default:
            return [self description];
    }
}

@end
