// NSUndoManager API that applications such as Xcode use.

#import <Foundation/NSArray.h>
#import <Foundation/NSException.h>
#import <Foundation/NSHashTable.h>
#import <Foundation/NSInvocation.h>
#import <Foundation/NSNotificationCenter.h>
#import <Foundation/NSRaise.h>
#import <Foundation/NSRunLoop.h>
#import <Foundation/NSSet.h>
#import <Foundation/NSString.h>
#import <Foundation/NSThread.h>
#import <Foundation/NSUndoGroup.h>
#import <Foundation/NSUndoManager.h>
#import <Foundation/NSValue.h>
#import <Block.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSUndoManagerAdditions : NSObject {
@public
    NSMutableSet * _discardableInvocations;
}
@end

@implementation _NSUndoManagerAdditions

- (void)dealloc
{
    [_discardableInvocations release];
    [super dealloc];
}

@end

static _NSUndoManagerAdditions *_NSUndoManagerAdditionsOf(NSUndoManager *object)
{
    static char key;
    _NSUndoManagerAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSUndoManagerAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _discardableInvocations (_NSUndoManagerAdditionsOf(self)->_discardableInvocations)

static NSHashTable *mainThreadPendingUndoManagers;
enum _NSUndoManagerState {
    NSUndoManagerNormal,
    NSUndoManagerUndoing,
    NSUndoManagerRedoing
};

@implementation NSUndoManager (Additions)

+ (void) _endTopLevelGroupings {
    if (![NSThread isMainThread]) {
        [NSException raise: NSInternalInconsistencyException
                    format: @"_endTopLevelGroupings must run on the main thread"];
    }

    for (NSUndoManager *manager in [mainThreadPendingUndoManagers allObjects]) {
        if (manager->_performRegistered && manager->_groupsByEvent &&
            manager->_state == NSUndoManagerNormal && [manager groupingLevel] == 1) {
            [manager _unregisterPerform];
            [manager endUndoGrouping];
        }
    }
}

- (void)_removeDiscardableInvocationsInGroup:(NSUndoGroup *)group
{
    for (NSInvocation *invocation in [group invocations])
        [_discardableInvocations removeObject:[NSValue valueWithPointer:invocation]];
}

- (void)_removeDiscardableInvocationsInGroup:(NSUndoGroup *)group target:(id)target
{
    for (NSInvocation *invocation in [group invocations]) {
        if ([invocation target] == target)
            [_discardableInvocations removeObject:[NSValue valueWithPointer:invocation]];
    }
}

@end
