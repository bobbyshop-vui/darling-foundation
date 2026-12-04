// NSScriptExecutionContext API that applications such as Xcode use.

#import <Foundation/NSScriptExecutionContext.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSScriptExecutionContextAdditions : NSObject {
@public
    id _topLevelObject;
}
@end

@implementation _NSScriptExecutionContextAdditions

- (void)dealloc
{
    [_topLevelObject release];
    [super dealloc];
}

@end

static _NSScriptExecutionContextAdditions *_NSScriptExecutionContextAdditionsOf(NSScriptExecutionContext *object)
{
    static char key;
    _NSScriptExecutionContextAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSScriptExecutionContextAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _topLevelObject (_NSScriptExecutionContextAdditionsOf(self)->_topLevelObject)

@implementation NSScriptExecutionContext (Additions)

- (void)setTopLevelObject:(id)object
{
    if (_topLevelObject != object)
    {
        [object retain];
        [_topLevelObject release];
        _topLevelObject = object;
    }
}

- (id)topLevelObject
{
    return _topLevelObject;
}

@end
