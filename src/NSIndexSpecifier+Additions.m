// NSIndexSpecifier API that applications such as Xcode use.

#import <Foundation/NSScriptObjectSpecifiers.h>
#import <Foundation/NSScriptClassDescription.h>
#import <Foundation/NSAppleEventDescriptor.h>
#import <Foundation/NSCoder.h>
#import <Foundation/NSString.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSIndexSpecifierAdditions : NSObject {
@public
    NSInteger _index;
}
@end

@implementation _NSIndexSpecifierAdditions
@end

static _NSIndexSpecifierAdditions *_NSIndexSpecifierAdditionsOf(NSIndexSpecifier *object)
{
    static char key;
    _NSIndexSpecifierAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSIndexSpecifierAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _index (_NSIndexSpecifierAdditionsOf(self)->_index)

@implementation NSIndexSpecifier (Additions)

- (NSInteger)index
{
	return _index;
}

- (instancetype)initWithContainerClassDescription:(NSScriptClassDescription *)classDescription containerSpecifier:(NSScriptObjectSpecifier *)containerSpecifier key:(NSString *)key index:(NSInteger)index
{
	if (!(self = [super initWithContainerClassDescription:classDescription containerSpecifier:containerSpecifier key:key]))
		return nil;
	_index = index;
	return self;
}

- (void)setIndex:(NSInteger)index
{
	_index = index;
}

@end
