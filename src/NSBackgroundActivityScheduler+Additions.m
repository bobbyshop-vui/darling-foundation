// NSBackgroundActivityScheduler API that applications such as Xcode use.

#import <Foundation/NSBackgroundActivityScheduler.h>
#import <Foundation/NSString.h>
#import <Foundation/NSException.h>
#import <dispatch/dispatch.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSBackgroundActivitySchedulerAdditions : NSObject {
@public
    BOOL _scheduled;
    BOOL _shouldDefer;
}
@end

@implementation _NSBackgroundActivitySchedulerAdditions
@end

static _NSBackgroundActivitySchedulerAdditions *_NSBackgroundActivitySchedulerAdditionsOf(NSBackgroundActivityScheduler *object)
{
    static char key;
    _NSBackgroundActivitySchedulerAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSBackgroundActivitySchedulerAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _scheduled (_NSBackgroundActivitySchedulerAdditionsOf(self)->_scheduled)
#define _shouldDefer (_NSBackgroundActivitySchedulerAdditionsOf(self)->_shouldDefer)

@implementation NSBackgroundActivityScheduler (Additions)

- (dispatch_queue_priority_t)_priority
{
    if (_qualityOfService >= NSQualityOfServiceUserInitiated)
        return DISPATCH_QUEUE_PRIORITY_HIGH;
    if (_qualityOfService >= NSQualityOfServiceUtility || _qualityOfService == NSQualityOfServiceDefault)
        return DISPATCH_QUEUE_PRIORITY_DEFAULT;
    return DISPATCH_QUEUE_PRIORITY_BACKGROUND;
}

@end
