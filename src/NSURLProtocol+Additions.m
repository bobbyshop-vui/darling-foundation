// NSURLProtocol API that applications such as Xcode use.

#import <Foundation/NSURLSession.h>
#import <objc/runtime.h>
#import <Foundation/NSURLProtocol.h>
#import <objc/runtime.h>

static char XCURLProtocolTaskKey;

@implementation NSURLProtocol (Additions)

- (NSURLSessionTask *)task
{
    return objc_getAssociatedObject(self, &XCURLProtocolTaskKey);
}

@end
