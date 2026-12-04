// NSScriptCommandDescription API that applications such as Xcode use.

#import <Foundation/NSScriptCommandDescription.h>
#import <Foundation/NSString.h>
#import <Foundation/NSCoder.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSScriptCommandDescriptionAdditions : NSObject {
@public
    NSString * _commandName;
    NSString * _returnType;
    NSString * _suiteName;
}
@end

@implementation _NSScriptCommandDescriptionAdditions

- (void)dealloc
{
    [_commandName release];
    [_returnType release];
    [_suiteName release];
    [super dealloc];
}

@end

static _NSScriptCommandDescriptionAdditions *_NSScriptCommandDescriptionAdditionsOf(NSScriptCommandDescription *object)
{
    static char key;
    _NSScriptCommandDescriptionAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSScriptCommandDescriptionAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _commandName (_NSScriptCommandDescriptionAdditionsOf(self)->_commandName)
#define _returnType (_NSScriptCommandDescriptionAdditionsOf(self)->_returnType)
#define _suiteName (_NSScriptCommandDescriptionAdditionsOf(self)->_suiteName)

@implementation NSScriptCommandDescription (Additions)

- (NSString *)commandName
{
	return _commandName ? _commandName : @"";
}

- (NSString *)returnType
{
	return _returnType;
}

- (NSString *)suiteName
{
	return _suiteName ? _suiteName : @"";
}

@end
