// NSUserScriptTask API that applications such as Xcode use.

#import <Foundation/NSUserScriptTask.h>
#import <Foundation/NSFileManager.h>
#import <Foundation/NSError.h>
#import <Foundation/NSURL.h>
#import <Foundation/NSString.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSUserScriptTaskAdditions : NSObject {
@public
    NSURL * _scriptURL;
}
@end

@implementation _NSUserScriptTaskAdditions

- (void)dealloc
{
    [_scriptURL release];
    [super dealloc];
}

@end

static _NSUserScriptTaskAdditions *_NSUserScriptTaskAdditionsOf(NSUserScriptTask *object)
{
    static char key;
    _NSUserScriptTaskAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSUserScriptTaskAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _scriptURL (_NSUserScriptTaskAdditionsOf(self)->_scriptURL)

@implementation NSUserScriptTask (Additions)

- (instancetype)initWithURL:(NSURL *)url error:(NSError **)error
{
    if (error)
        *error = nil;

    BOOL isDirectory = NO;
    NSString *path = [url path];
    if (![url isFileURL] || ![[NSFileManager defaultManager] fileExistsAtPath:path isDirectory:&isDirectory] || isDirectory) {
        if (error)
            *error = [NSError errorWithDomain:@"NSUserScriptTaskErrorDomain" code:1 userInfo:nil];
        [self release];
        return nil;
    }

    NSString *extension = [path pathExtension];
    BOOL isAppleScript = [extension caseInsensitiveCompare:@"scpt"] == NSOrderedSame ||
                         [extension caseInsensitiveCompare:@"applescript"] == NSOrderedSame;
    if (!isAppleScript) {
        if (error)
            *error = [NSError errorWithDomain:@"NSUserScriptTaskErrorDomain" code:2 userInfo:nil];
        [self release];
        return nil;
    }
    if ([self class] == [NSUserScriptTask class] && isAppleScript) {
        [self release];
        self = [[NSUserAppleScriptTask alloc] init];
        if (!self)
            return nil;
    }

    self = [super init];
    if (self)
        _scriptURL = [url copy];
    return self;
}

- (NSURL *)scriptURL
{
    return _scriptURL;
}

@end
