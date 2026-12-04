// NSData API that applications such as Xcode use.

#import <objc/runtime.h>
#import <Foundation/NSData.h>
#import <Foundation/NSRange.h>
#import <objc/runtime.h>

@implementation NSData (Additions)

- (BOOL)_isCompact
{
    NSUInteger length = [self length];
    __block BOOL compact = YES;
    [self enumerateByteRangesUsingBlock:^(const void *bytes, NSRange byteRange, BOOL *stop) {
        if (byteRange.length != length)
        {
            compact = NO;
        }
        *stop = YES;
    }];
    return compact;
}

@end
