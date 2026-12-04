/*
 This file is part of Darling.

 Copyright (C) 2019 Lubos Dolezel

 Darling is free software: you can redistribute it and/or modify
 it under the terms of the GNU General Public License as published by
 the Free Software Foundation, either version 3 of the License, or
 (at your option) any later version.

 Darling is distributed in the hope that it will be useful,
 but WITHOUT ANY WARRANTY; without even the implied warranty of
 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 GNU General Public License for more details.

 You should have received a copy of the GNU General Public License
 along with Darling.  If not, see <http://www.gnu.org/licenses/>.
*/

#import <Foundation/NSExtensionContext.h>
#import <Foundation/NSArray.h>
#import <Foundation/NSDictionary.h>
#import <Foundation/NSMethodSignature.h>
#import <Foundation/NSInvocation.h>

NSString * const NSExtensionItemsAndErrorsKey = @"NSExtensionItemsAndErrorsKey";

/* Undocumented */
NSString * const NSExtensionPointName = @"NSExtensionPointName";
/* End undocumented */

@implementation NSExtensionContext

- (NSMethodSignature *)methodSignatureForSelector:(SEL)aSelector {
    return [NSMethodSignature signatureWithObjCTypes: "v@:"];
}

- (void)forwardInvocation:(NSInvocation *)anInvocation {
    NSLog(@"Stub called: %@ in %@", NSStringFromSelector([anInvocation selector]), [self class]);
}

@end

// A private class; the SDK's headers do not declare it.
@interface NSExtension : NSObject
@end

@implementation NSExtension

// Darling runs no app extensions: matching finds none.
+ (id)beginMatchingExtensionsWithAttributes:(NSDictionary *)attributes completion:(void (^)(NSArray *extensions, NSError *error))completion {
    if (completion != nil)
        completion(@[], nil);
    return [[[NSObject alloc] init] autorelease];
}

+ (void)endMatchingExtensions:(id)token {
}

+ (NSArray *)extensionsWithMatchingAttributes:(NSDictionary *)attributes error:(NSError **)error {
    return @[];
}

- (NSMethodSignature *)methodSignatureForSelector:(SEL)aSelector {
    return [NSMethodSignature signatureWithObjCTypes: "v@:"];
}

- (void)forwardInvocation:(NSInvocation *)anInvocation {
    NSLog(@"Stub called: %@ in %@", NSStringFromSelector([anInvocation selector]), [self class]);
}

@end
