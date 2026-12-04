// NSScriptCommand API that applications such as Xcode use.

#import <Foundation/NSScriptCommand.h>
#import <Foundation/NSDictionary.h>
#import <Foundation/NSString.h>
#import <Foundation/NSCoder.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSScriptCommandAdditions : NSObject {
@public
    NSDictionary * _arguments;
    NSInteger _scriptErrorNumber;
    NSString * _scriptErrorString;
}
@end

@implementation _NSScriptCommandAdditions

- (void)dealloc
{
    [_arguments release];
    [_scriptErrorString release];
    [super dealloc];
}

@end

static _NSScriptCommandAdditions *_NSScriptCommandAdditionsOf(NSScriptCommand *object)
{
    static char key;
    _NSScriptCommandAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSScriptCommandAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _arguments (_NSScriptCommandAdditionsOf(self)->_arguments)
#define _scriptErrorNumber (_NSScriptCommandAdditionsOf(self)->_scriptErrorNumber)
#define _scriptErrorString (_NSScriptCommandAdditionsOf(self)->_scriptErrorString)

@implementation NSScriptCommand (Additions)

- (NSDictionary *)arguments
{
    return _arguments ? _arguments : [NSDictionary dictionary];
}

- (NSDictionary *)evaluatedArguments
{
    return [self arguments];
}

- (id)performDefaultImplementation
{
    return nil;
}

- (void)setArguments:(NSDictionary *)arguments
{
    NSDictionary *copy = [arguments copy];
    [_arguments release];
    _arguments = copy;
}

- (void)setScriptErrorNumber:(NSInteger)errorNumber
{
    _scriptErrorNumber = errorNumber;
}

- (void)setScriptErrorString:(NSString *)errorString
{
    NSString *copy = [errorString copy];
    [_scriptErrorString release];
    _scriptErrorString = copy;
}

@end
