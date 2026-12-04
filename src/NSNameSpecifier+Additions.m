// NSNameSpecifier API that applications such as Xcode use.

#import <Foundation/NSScriptObjectSpecifiers.h>
#import <Foundation/NSScriptClassDescription.h>
#import <Foundation/NSAppleEventDescriptor.h>
#import <Foundation/NSCoder.h>
#import <Foundation/NSString.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSNameSpecifierAdditions : NSObject {
@public
    NSString * _name;
}
@end

@implementation _NSNameSpecifierAdditions

- (void)dealloc
{
    [_name release];
    [super dealloc];
}

@end

static _NSNameSpecifierAdditions *_NSNameSpecifierAdditionsOf(NSNameSpecifier *object)
{
    static char key;
    _NSNameSpecifierAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSNameSpecifierAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _name (_NSNameSpecifierAdditionsOf(self)->_name)

@implementation NSNameSpecifier (Additions)

- (instancetype)initWithContainerClassDescription:(NSScriptClassDescription *)classDescription containerSpecifier:(NSScriptObjectSpecifier *)containerSpecifier key:(NSString *)key name:(NSString *)name
{
	if (!(self = [super initWithContainerClassDescription:classDescription containerSpecifier:containerSpecifier key:key]))
		return nil;
	_name = [name copy];
	return self;
}

- (NSString *)name
{
	return _name ? _name : @"";
}

- (void)setName:(NSString *)name
{
	NSString *copy = [name copy];
	if (_name != copy)
	{
		[_name release];
		_name = copy;
	}
	else
	{
		[copy release];
	}
}

@end
