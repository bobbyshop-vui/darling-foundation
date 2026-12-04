// NSConnection API that applications such as Xcode use.

#import <Foundation/NSConnection.h>
#import "NSConnectionInternal.h"
#import <Foundation/NSDistantObject.h>
#import <Foundation/NSInvocation.h>
#import <Foundation/NSMethodSignature.h>
#import <Foundation/NSAutoreleasePool.h>
#import <Foundation/NSMachBootstrapServer.h>
#import <Foundation/NSPortMessage.h>
#import <Foundation/NSArray.h>
#import <Foundation/NSDictionary.h>
#import <Foundation/NSException.h>
#import <Foundation/NSRunLoop.h>
#import <Foundation/NSNumber.h>
#import <Foundation/NSData.h>
#import <Foundation/NSDate.h>
#import <Foundation/NSPort.h>
#import <Foundation/NSThread.h>
#import <Foundation/NSUserDefaults.h>
#import "NSConcreteDistantObjectRequest.h"
#import "NSConcretePortCoder.h"
#import "NSKeyedPortCoder.h"
#import "NSUnkeyedPortCoder.h"
#include <stdatomic.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSConnectionAdditions : NSObject {
@public
    NSUInteger _statRepliesReceived;
    NSUInteger _statRepliesSent;
    NSUInteger _statRequestsReceived;
    NSUInteger _statRequestsSent;
}
@end

@implementation _NSConnectionAdditions
@end

static _NSConnectionAdditions *_NSConnectionAdditionsOf(NSConnection *object)
{
    static char key;
    _NSConnectionAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSConnectionAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _statRepliesReceived (_NSConnectionAdditionsOf(self)->_statRepliesReceived)
#define _statRepliesSent (_NSConnectionAdditionsOf(self)->_statRepliesSent)
#define _statRequestsReceived (_NSConnectionAdditionsOf(self)->_statRequestsReceived)
#define _statRequestsSent (_NSConnectionAdditionsOf(self)->_statRequestsSent)

@implementation NSConnection (Additions)

- (NSDictionary *) statistics {
    return @{
        @"NSConnectionRepliesReceived": @(__atomic_load_n(&_statRepliesReceived, __ATOMIC_RELAXED)),
        @"NSConnectionRepliesSent": @(__atomic_load_n(&_statRepliesSent, __ATOMIC_RELAXED)),
        @"NSConnectionRequestsReceived": @(__atomic_load_n(&_statRequestsReceived, __ATOMIC_RELAXED)),
        @"NSConnectionRequestsSent": @(__atomic_load_n(&_statRequestsSent, __ATOMIC_RELAXED)),
    };
}

@end
