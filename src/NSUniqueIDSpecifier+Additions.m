// NSUniqueIDSpecifier API that applications such as Xcode use.

#import <Foundation/NSScriptObjectSpecifiers.h>
#import <Foundation/NSScriptClassDescription.h>
#import <Foundation/NSAppleEventDescriptor.h>
#import <Foundation/NSCoder.h>
#import <Foundation/NSString.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSUniqueIDSpecifierAdditions : NSObject {
@public
    id _uniqueID;
}
@end

@implementation _NSUniqueIDSpecifierAdditions

- (void)dealloc
{
    [_uniqueID release];
    [super dealloc];
}

@end

static _NSUniqueIDSpecifierAdditions *_NSUniqueIDSpecifierAdditionsOf(NSUniqueIDSpecifier *object)
{
    static char key;
    _NSUniqueIDSpecifierAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSUniqueIDSpecifierAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _uniqueID (_NSUniqueIDSpecifierAdditionsOf(self)->_uniqueID)

@implementation NSUniqueIDSpecifier (Additions)

- (instancetype)initWithContainerClassDescription:(NSScriptClassDescription *)classDescription containerSpecifier:(NSScriptObjectSpecifier *)containerSpecifier key:(NSString *)key uniqueID:(id)uniqueID
{
	if (!(self = [super initWithContainerClassDescription:classDescription containerSpecifier:containerSpecifier key:key]))
		return nil;
	_uniqueID = [uniqueID retain];
	return self;
}

- (void)setUniqueID:(id)uniqueID
{
	if (_uniqueID != uniqueID)
	{
		[uniqueID retain];
		[_uniqueID release];
		_uniqueID = uniqueID;
	}
}

- (id)uniqueID
{
	return _uniqueID;
}

@end
