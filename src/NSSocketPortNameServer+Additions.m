// NSSocketPortNameServer API that applications such as Xcode use.

#import <Foundation/NSPortNameServer.h>
#import <objc/runtime.h>

@implementation NSSocketPortNameServer (Additions)

+ (NSSocketPortNameServer *)sharedInstance
{
    static NSSocketPortNameServer *instance = nil;
    @synchronized(self) {
        if (instance == nil)
            instance = [[self alloc] init];
    }
    return instance;
}

@end
