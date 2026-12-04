// NSMetadataQuery API that applications such as Xcode use.

#import <Foundation/NSMetadata.h>
#import <Foundation/NSMethodSignature.h>
#import <Foundation/NSInvocation.h>
#import <Foundation/NSURL.h>
#import <Foundation/NSOperation.h>
#import <Foundation/NSArray.h>
#import <Foundation/NSDictionary.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSMetadataQueryAdditions : NSObject {
@public
    NSOperationQueue * _operationQueue;
}
@end

@implementation _NSMetadataQueryAdditions

- (void)dealloc
{
    [_operationQueue release];
    [super dealloc];
}

@end

static _NSMetadataQueryAdditions *_NSMetadataQueryAdditionsOf(NSMetadataQuery *object)
{
    static char key;
    _NSMetadataQueryAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSMetadataQueryAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _operationQueue (_NSMetadataQueryAdditionsOf(self)->_operationQueue)

@implementation NSMetadataQuery (Additions)

- (NSOperationQueue *)operationQueue
{
    return _operationQueue;
}

- (void)setOperationQueue:(NSOperationQueue *)operationQueue
{
    if (_operationQueue != operationQueue)
    {
        [_operationQueue release];
        _operationQueue = [operationQueue retain];
    }
}

@end
