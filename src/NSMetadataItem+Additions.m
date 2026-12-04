// NSMetadataItem API that applications such as Xcode use.

#import <Foundation/NSMetadata.h>
#import <Foundation/NSMethodSignature.h>
#import <Foundation/NSInvocation.h>
#import <Foundation/NSURL.h>
#import <Foundation/NSOperation.h>
#import <Foundation/NSArray.h>
#import <Foundation/NSDictionary.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSMetadataItemAdditions : NSObject {
@public
    NSURL * _url;
}
@end

@implementation _NSMetadataItemAdditions

- (void)dealloc
{
    [_url release];
    [super dealloc];
}

@end

static _NSMetadataItemAdditions *_NSMetadataItemAdditionsOf(NSMetadataItem *object)
{
    static char key;
    _NSMetadataItemAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSMetadataItemAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _url (_NSMetadataItemAdditionsOf(self)->_url)

@implementation NSMetadataItem (Additions)

- (id)initWithURL:(NSURL *)url
{
    self = [super init];
    if (self != nil)
    {
        _url = [url retain];
    }
    return self;
}

@end
