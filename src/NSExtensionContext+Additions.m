// NSExtensionContext API that applications such as Xcode use.

#import <Foundation/NSExtensionContext.h>
#import <Foundation/NSMethodSignature.h>
#import <Foundation/NSInvocation.h>
#import <Foundation/NSError.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSExtensionContextAdditions : NSObject {
@public
    NSError * _extensionCancellationError;
}
@end

@implementation _NSExtensionContextAdditions

- (void)dealloc
{
    [_extensionCancellationError release];
    [super dealloc];
}

@end

static _NSExtensionContextAdditions *_NSExtensionContextAdditionsOf(NSExtensionContext *object)
{
    static char key;
    _NSExtensionContextAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSExtensionContextAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _extensionCancellationError (_NSExtensionContextAdditionsOf(self)->_extensionCancellationError)

@implementation NSExtensionContext (Additions)

- (void)cancelRequestWithError:(NSError *)error
{
    if (error != _extensionCancellationError)
    {
        [_extensionCancellationError release];
        _extensionCancellationError = [error retain];
    }
}

@end
