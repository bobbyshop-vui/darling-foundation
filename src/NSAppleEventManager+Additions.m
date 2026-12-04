// NSAppleEventManager API that applications such as Xcode use.

#import <Foundation/NSAppleEventManager.h>
#import <Foundation/NSMethodSignature.h>
#import <Foundation/NSInvocation.h>
#import <Foundation/NSArray.h>
#import <Foundation/NSDictionary.h>
#import <Foundation/NSString.h>
#import <Foundation/NSValue.h>
#import <CarbonCore/MacErrors.h>
#import <objc/runtime.h>

@implementation NSAppleEventManager (Additions)

- (OSErr)dispatchRawAppleEvent:(const AppleEvent *)theAppleEvent
                 withRawReply:(AppleEvent *)theReply
                handlerRefCon:(SRefCon)handlerRefCon
{
    /*
     * Reading the event's class and ID needs a working
     * NSAppleEventDescriptor, which Foundation does not have yet, so a raw
     * event cannot be routed to the handlers registered below.
     */
    return errAEEventNotHandled;
}

@end
