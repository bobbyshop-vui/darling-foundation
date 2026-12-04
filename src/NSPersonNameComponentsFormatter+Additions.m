// NSPersonNameComponentsFormatter API that applications such as Xcode use.

#import <Foundation/NSPersonNameComponentsFormatter.h>
#import <Foundation/NSArray.h>
#import <Foundation/NSAttributedString.h>
#import <Foundation/NSMutableAttributedString.h>
#import <Foundation/NSCharacterSet.h>
#import <Foundation/NSCoder.h>
#import <Foundation/NSDictionary.h>
#import <Foundation/NSString.h>
#import <objc/runtime.h>

static BOOL NSPNCNonEmpty(NSString *s)
{
    return s != nil && [s length] > 0;
}

static NSString *NSPNCInitial(NSString *s)
{
    if (!NSPNCNonEmpty(s)) {
        return nil;
    }
    NSRange r = [s rangeOfComposedCharacterSequenceAtIndex:0];
    return [[s substringWithRange:r] uppercaseString];
}

@implementation NSPersonNameComponentsFormatter (Additions)

+ (BOOL)supportsSecureCoding
{
    return YES;
}

- (NSArray *)partsForComponents:(NSPersonNameComponents *)components
{
    if (_phonetic) {
        NSPersonNameComponents *phonetic = [components phoneticRepresentation];
        if (phonetic != nil) {
            components = phonetic;
        }
    }

    NSString *prefix = [components namePrefix];
    NSString *given = [components givenName];
    NSString *middle = [components middleName];
    NSString *family = [components familyName];
    NSString *suffix = [components nameSuffix];
    NSString *nickname = [components nickname];
    NSMutableArray *parts = [NSMutableArray array];

    void (^add)(NSString *, NSString *) = ^(NSString *text, NSString *key) {
        if (NSPNCNonEmpty(text)) {
            [parts addObject:[NSArray arrayWithObjects:text, key, nil]];
        }
    };

    switch (_style) {
    case NSPersonNameComponentsFormatterStyleShort:
        if (NSPNCNonEmpty(nickname)) {
            add(nickname, NSPersonNameComponentNickname);
        } else if (NSPNCNonEmpty(given)) {
            add(given, NSPersonNameComponentGivenName);
        } else {
            add(family, NSPersonNameComponentFamilyName);
        }
        break;
    case NSPersonNameComponentsFormatterStyleLong:
        add(prefix, NSPersonNameComponentPrefix);
        add(given, NSPersonNameComponentGivenName);
        add(middle, NSPersonNameComponentMiddleName);
        add(family, NSPersonNameComponentFamilyName);
        add(suffix, NSPersonNameComponentSuffix);
        break;
    case NSPersonNameComponentsFormatterStyleAbbreviated:
        add(NSPNCInitial(given), NSPersonNameComponentGivenName);
        add(NSPNCInitial(middle), NSPersonNameComponentMiddleName);
        add(NSPNCInitial(family), NSPersonNameComponentFamilyName);
        break;
    case NSPersonNameComponentsFormatterStyleDefault:
    case NSPersonNameComponentsFormatterStyleMedium:
    default:
        add(given, NSPersonNameComponentGivenName);
        add(family, NSPersonNameComponentFamilyName);
        break;
    }
    return parts;
}

@end
