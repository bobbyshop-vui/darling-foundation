// NSSharedKeySet API that applications such as Xcode use.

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
#import <objc/runtime.h>

static void RequireKeyedCoding(NSCoder *coder, NSString *className, NSString *selectorName)
{
    if (![coder allowsKeyedCoding])
    {
        [NSException raise:@"NSInvalidArchiveOperationException"
                    format:@"%@ %@ requires a keyed coder", className, selectorName];
    }
}

@implementation NSSharedKeySet (Additions)

- (void)encodeWithCoder:(NSCoder *)coder
{
    RequireKeyedCoding(coder, @"NSSharedKeySet", @"encodeWithCoder:");
    [coder encodeObject:[self allKeys] forKey:@"keys"];
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    RequireKeyedCoding(coder, @"NSSharedKeySet", @"initWithCoder:");
    NSArray *keys = [coder decodeObjectForKey:@"keys"];
    if (![keys isKindOfClass:[NSArray class]])
    {
        keys = [NSArray array];
    }

    NSUInteger count = [keys count];
    id *objects = count == 0 ? NULL : malloc(sizeof(id) * count);
    if (count != 0 && objects == NULL)
    {
        [NSException raise:NSMallocException format:@"Unable to decode NSSharedKeySet keys"];
    }
    if (count != 0)
    {
        [keys getObjects:objects range:NSMakeRange(0, count)];
    }
    self = [self initWithKeys:objects count:count];
    free(objects);
    return self;
}

@end
