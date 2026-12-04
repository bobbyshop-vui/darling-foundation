// NSMutableAttributedString API that applications such as Xcode use.

#import <Foundation/NSAttributedString.h>
#import "NSAttributedStringInternal.h"
#import "NSStringInternal.h"
#import <Foundation/NSPortCoder.h>
#import <Foundation/NSData.h>
#import <Foundation/NSCoder.h>
#import <Foundation/NSArray.h>
#import <Foundation/NSDictionary.h>
#import <Foundation/NSError.h>
#import <dispatch/dispatch.h>
#import <objc/runtime.h>

@implementation NSMutableAttributedString (Additions)

- (BOOL)readFromData:(NSData *)data options:(NSDictionary *)opts documentAttributes:(NSDictionary **)dict error:(NSError **)error
{
    NSString *documentType = [opts objectForKey:@"DocumentType"];
    if (documentType == nil)
    {
        const char *bytes = [data bytes];
        NSUInteger length = [data length];
        if (length >= 5 && strncmp(bytes, "{\\rtf", 5) == 0)
        {
            documentType = @"NSRTF";
        }
        else if (length >= 5 && (strncasecmp(bytes, "<html", 5) == 0 || strncasecmp(bytes, "<!doc", 5) == 0))
        {
            documentType = @"NSHTML";
        }
        else
        {
            documentType = @"NSPlainText";
        }
    }

    if (data == nil || ![documentType isEqual:@"NSPlainText"])
    {
        if (error != NULL)
        {
            *error = [NSError errorWithDomain:NSCocoaErrorDomain code:(data == nil ? 256 : 3328) userInfo:@{
                NSLocalizedDescriptionKey: data == nil ? @"The file couldn\u2019t be opened." : @"The document type is not supported.",
            }];
        }
        return NO;
    }

    NSString *string = nil;
    NSNumber *encodingOption = [opts objectForKey:@"CharacterEncoding"];
    if (encodingOption != nil)
    {
        string = [[[NSString alloc] initWithData:data encoding:[encodingOption unsignedIntegerValue]] autorelease];
    }
    else
    {
        string = [[[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding] autorelease];
        if (string == nil)
        {
            string = [[[NSString alloc] initWithData:data encoding:NSISOLatin1StringEncoding] autorelease];
        }
    }
    if (string == nil)
    {
        if (error != NULL)
        {
            *error = [NSError errorWithDomain:NSCocoaErrorDomain code:264 userInfo:@{
                NSLocalizedDescriptionKey: @"The file couldn\u2019t be opened because the text encoding of its contents can\u2019t be determined.",
            }];
        }
        return NO;
    }

    NSDictionary *defaultAttributes = [opts objectForKey:@"DefaultAttributes"];
    NSAttributedString *loaded = [[NSAttributedString alloc] initWithString:string attributes:defaultAttributes ?: [NSDictionary dictionary]];
    [self setAttributedString:loaded];
    [loaded release];

    if (dict != NULL)
    {
        *dict = @{ @"DocumentType": @"NSPlainText" };
    }
    return YES;
}

@end
