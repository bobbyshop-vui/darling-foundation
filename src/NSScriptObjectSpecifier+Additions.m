// NSScriptObjectSpecifier API that applications such as Xcode use.

#import <Foundation/NSScriptObjectSpecifiers.h>
#import <Foundation/NSScriptClassDescription.h>
#import <Foundation/NSAppleEventDescriptor.h>
#import <Foundation/NSCoder.h>
#import <Foundation/NSString.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSScriptObjectSpecifierAdditions : NSObject {
@public
    NSScriptClassDescription * _containerClassDescription;
    NSScriptObjectSpecifier * _containerSpecifier;
    NSString * _key;
}
@end

@implementation _NSScriptObjectSpecifierAdditions

- (void)dealloc
{
    [_containerClassDescription release];
    [_containerSpecifier release];
    [_key release];
    [super dealloc];
}

@end

static _NSScriptObjectSpecifierAdditions *_NSScriptObjectSpecifierAdditionsOf(NSScriptObjectSpecifier *object)
{
    static char key;
    _NSScriptObjectSpecifierAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSScriptObjectSpecifierAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _containerClassDescription (_NSScriptObjectSpecifierAdditionsOf(self)->_containerClassDescription)
#define _containerSpecifier (_NSScriptObjectSpecifierAdditionsOf(self)->_containerSpecifier)
#define _key (_NSScriptObjectSpecifierAdditionsOf(self)->_key)

@implementation NSScriptObjectSpecifier (Additions)

- (NSAppleEventDescriptor *)descriptor
{
	// Cocotron's Apple Event descriptor does not encode object-specifier records yet.
	return [NSAppleEventDescriptor nullDescriptor];
}

- (instancetype)initWithContainerClassDescription:(NSScriptClassDescription *)classDescription containerSpecifier:(NSScriptObjectSpecifier *)containerSpecifier key:(NSString *)key
{
	if (!(self = [super init]))
		return nil;
	_containerClassDescription = [classDescription retain];
	_containerSpecifier = [containerSpecifier retain];
	_key = [key copy];
	return self;
}

- (instancetype)initWithContainerSpecifier:(NSScriptObjectSpecifier *)containerSpecifier key:(NSString *)key
{
	return [self initWithContainerClassDescription:nil containerSpecifier:containerSpecifier key:key];
}

- (NSString *)key
{
	return _key ? _key : @"";
}

- (void)setKey:(NSString *)key
{
	NSString *copy = [key copy];
	if (_key != copy)
	{
		[_key release];
		_key = copy;
	}
	else
	{
		[copy release];
	}
}

@end
