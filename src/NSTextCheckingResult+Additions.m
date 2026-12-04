// NSTextCheckingResult API that applications such as Xcode use.

#import <Foundation/NSArray.h>
#import <Foundation/NSData.h>
#import <Foundation/NSDictionary.h>
#import <Foundation/NSDecimalNumber.h>
#import <Foundation/NSException.h>
#import <Foundation/NSRegularExpression.h>
#import <CoreFoundation/NSSharedKeySet.h>
#import <Foundation/NSTextCheckingResult.h>
#import <Foundation/NSURL.h>
#import <Foundation/NSURLRequest.h>
#import <Foundation/NSURLResponse.h>
#import <Foundation/NSValue.h>
#import "NSTransitInformationCheckingResult.h"
#import "NSPhoneNumberCheckingResult.h"
#import "NSRegularExpressionCheckingResult.h"
#import "NSLinkCheckingResult.h"
#import "NSDateCheckingResult.h"
#import "NSGrammarCheckingResult.h"
#import "NSSpellCheckingResult.h"
#import "NSOrthographyCheckingResult.h"
#import "NSAddressCheckingResult.h"
#import <objc/runtime.h>
#import <objc/runtime.h>

static void RequireKeyedCoding(NSCoder *coder, NSString *className, NSString *selectorName)
{
    if (![coder allowsKeyedCoding])
    {
        [NSException raise:@"NSInvalidArchiveOperationException"
                    format:@"%@ %@ requires a keyed coder", className, selectorName];
    }
}

static NSRange DecodeCheckingRange(NSCoder *coder)
{
    NSValue *value = [coder decodeObjectForKey:@"range"];
    if ([value respondsToSelector:@selector(rangeValue)])
    {
        return [value rangeValue];
    }
    return NSMakeRange(NSNotFound, 0);
}

@implementation NSTextCheckingResult (Additions)

- (void)encodeWithCoder:(NSCoder *)coder
{
    RequireKeyedCoding(coder, @"NSTextCheckingResult", @"encodeWithCoder:");
    [coder encodeObject:[NSNumber numberWithUnsignedLongLong:[self resultType]] forKey:@"type"];
    [coder encodeObject:[NSValue valueWithRange:[self range]] forKey:@"range"];

    switch ([self resultType])
    {
        case NSTextCheckingTypeOrthography:
            [coder encodeObject:[self orthography] forKey:@"orthography"];
            break;
        case NSTextCheckingTypeGrammar:
            [coder encodeObject:[self grammarDetails] forKey:@"grammarDetails"];
            break;
        case NSTextCheckingTypeDate:
            [coder encodeObject:[self date] forKey:@"date"];
            [coder encodeObject:[self timeZone] forKey:@"timeZone"];
            [coder encodeObject:[NSNumber numberWithDouble:[self duration]] forKey:@"duration"];
            break;
        case NSTextCheckingTypeAddress:
        case NSTextCheckingTypeTransitInformation:
            [coder encodeObject:[self components] forKey:@"components"];
            break;
        case NSTextCheckingTypeLink:
            [coder encodeObject:[self URL] forKey:@"URL"];
            break;
        case NSTextCheckingTypeQuote:
        case NSTextCheckingTypeDash:
        case NSTextCheckingTypeReplacement:
        case NSTextCheckingTypeCorrection:
            [coder encodeObject:[self replacementString] forKey:@"replacementString"];
            break;
        case NSTextCheckingTypeRegularExpression:
        {
            NSMutableArray *ranges = [NSMutableArray arrayWithCapacity:[self numberOfRanges]];
            for (NSUInteger index = 0; index < [self numberOfRanges]; ++index)
            {
                [ranges addObject:[NSValue valueWithRange:[self rangeAtIndex:index]]];
            }
            [coder encodeObject:ranges forKey:@"ranges"];
            [coder encodeObject:[self regularExpression] forKey:@"regularExpression"];
            break;
        }
        case NSTextCheckingTypePhoneNumber:
            [coder encodeObject:[self phoneNumber] forKey:@"phoneNumber"];
            break;
        case NSTextCheckingTypeSpelling:
            break;
        default:
            [NSException raise:@"NSInvalidArchiveOperationException"
                        format:@"Unsupported NSTextCheckingResult type %llu", (unsigned long long)[self resultType]];
    }
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    RequireKeyedCoding(coder, @"NSTextCheckingResult", @"initWithCoder:");
    NSTextCheckingType type = (NSTextCheckingType)[[coder decodeObjectForKey:@"type"] unsignedLongLongValue];
    NSRange range = DecodeCheckingRange(coder);
    NSTextCheckingResult *result = nil;

    switch (type)
    {
        case NSTextCheckingTypeOrthography:
            result = [NSTextCheckingResult orthographyCheckingResultWithRange:range orthography:[coder decodeObjectForKey:@"orthography"]];
            break;
        case NSTextCheckingTypeSpelling:
            result = [NSTextCheckingResult spellCheckingResultWithRange:range];
            break;
        case NSTextCheckingTypeGrammar:
            result = [NSTextCheckingResult grammarCheckingResultWithRange:range details:[coder decodeObjectForKey:@"grammarDetails"]];
            break;
        case NSTextCheckingTypeDate:
            result = [NSTextCheckingResult dateCheckingResultWithRange:range
                                                                  date:[coder decodeObjectForKey:@"date"]
                                                              timeZone:[coder decodeObjectForKey:@"timeZone"]
                                                              duration:[[coder decodeObjectForKey:@"duration"] doubleValue]];
            break;
        case NSTextCheckingTypeAddress:
            result = [NSTextCheckingResult addressCheckingResultWithRange:range components:[coder decodeObjectForKey:@"components"]];
            break;
        case NSTextCheckingTypeLink:
            result = [NSTextCheckingResult linkCheckingResultWithRange:range URL:[coder decodeObjectForKey:@"URL"]];
            break;
        case NSTextCheckingTypeQuote:
            result = [NSTextCheckingResult quoteCheckingResultWithRange:range replacementString:[coder decodeObjectForKey:@"replacementString"]];
            break;
        case NSTextCheckingTypeDash:
            result = [NSTextCheckingResult dashCheckingResultWithRange:range replacementString:[coder decodeObjectForKey:@"replacementString"]];
            break;
        case NSTextCheckingTypeReplacement:
            result = [NSTextCheckingResult replacementCheckingResultWithRange:range replacementString:[coder decodeObjectForKey:@"replacementString"]];
            break;
        case NSTextCheckingTypeCorrection:
            result = [NSTextCheckingResult correctionCheckingResultWithRange:range replacementString:[coder decodeObjectForKey:@"replacementString"]];
            break;
        case NSTextCheckingTypeRegularExpression:
        {
            NSArray *encodedRanges = [coder decodeObjectForKey:@"ranges"];
            NSUInteger count = [encodedRanges count];
            if (count == 0)
            {
                count = 1;
            }
            NSRange *ranges = malloc(sizeof(NSRange) * count);
            if (ranges == NULL)
            {
                [NSException raise:NSMallocException format:@"Unable to decode regular-expression ranges"];
            }
            for (NSUInteger index = 0; index < count; ++index)
            {
                ranges[index] = index < [encodedRanges count]
                    ? [[encodedRanges objectAtIndex:index] rangeValue]
                    : range;
            }
            result = [NSTextCheckingResult regularExpressionCheckingResultWithRanges:ranges
                                                                                count:count
                                                                    regularExpression:[coder decodeObjectForKey:@"regularExpression"]];
            free(ranges);
            break;
        }
        case NSTextCheckingTypePhoneNumber:
            result = [NSTextCheckingResult phoneNumberCheckingResultWithRange:range phoneNumber:[coder decodeObjectForKey:@"phoneNumber"]];
            break;
        case NSTextCheckingTypeTransitInformation:
            result = [NSTextCheckingResult transitInformationCheckingResultWithRange:range components:[coder decodeObjectForKey:@"components"]];
            break;
        default:
            [self release];
            [NSException raise:@"NSInvalidArchiveOperationException"
                        format:@"Unsupported NSTextCheckingResult type %llu", (unsigned long long)type];
            return nil;
    }

    [self release];
    return [result retain];
}

- (NSRange)rangeAtIndex:(NSUInteger)index
{
    if (index != 0)
        [NSException raise:NSRangeException format:@"Range index %lu is out of bounds", (unsigned long)index];
    return [self range];
}

@end
