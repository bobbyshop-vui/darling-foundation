// NSExtensionItem API that applications such as Xcode use.

#import <Foundation/NSExtensionItem.h>
#import <Foundation/NSArray.h>
#import <Foundation/NSAttributedString.h>
#import <Foundation/NSCoder.h>
#import <Foundation/NSDictionary.h>
#import <Foundation/NSItemProvider.h>
#import <Foundation/NSSet.h>
#import <objc/runtime.h>

// What these methods keep for each object.
@interface _NSExtensionItemAdditions : NSObject {
@public
    NSAttributedString * _attributedTitle;
    NSAttributedString * _attributedContentText;
    NSArray * _attachments;
}
@end

@implementation _NSExtensionItemAdditions

- (void)dealloc
{
    [_attributedTitle release];
    [_attributedContentText release];
    [_attachments release];
    [super dealloc];
}

@end

static _NSExtensionItemAdditions *_NSExtensionItemAdditionsOf(NSExtensionItem *object)
{
    static char key;
    _NSExtensionItemAdditions *additions = objc_getAssociatedObject(object, &key);
    if (additions == nil)
    {
        additions = [[_NSExtensionItemAdditions alloc] init];
        objc_setAssociatedObject(object, &key, additions, OBJC_ASSOCIATION_RETAIN);
        [additions release];
    }
    return additions;
}

#define _attributedTitle (_NSExtensionItemAdditionsOf(self)->_attributedTitle)
#define _attributedContentText (_NSExtensionItemAdditionsOf(self)->_attributedContentText)
#define _attachments (_NSExtensionItemAdditionsOf(self)->_attachments)

@implementation NSExtensionItem (Additions)

+ (BOOL)supportsSecureCoding
{
    return YES;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:_attributedTitle forKey:NSExtensionItemAttributedTitleKey];
    [coder encodeObject:_attributedContentText forKey:NSExtensionItemAttributedContentTextKey];
    [coder encodeObject:_attachments forKey:NSExtensionItemAttachmentsKey];
    [coder encodeObject:_userInfo forKey:@"NSExtensionItemUserInfoKey"];
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    if ((self = [super init])) {
        _attributedTitle = [[coder decodeObjectOfClass:[NSAttributedString class] forKey:NSExtensionItemAttributedTitleKey] copy];
        _attributedContentText = [[coder decodeObjectOfClass:[NSAttributedString class] forKey:NSExtensionItemAttributedContentTextKey] copy];
        NSSet *arrayClasses = [NSSet setWithObjects:[NSArray class], [NSItemProvider class], nil];
        _attachments = [[coder decodeObjectOfClasses:arrayClasses forKey:NSExtensionItemAttachmentsKey] copy];
        NSSet *plistClasses = [NSSet setWithObjects:[NSDictionary class], [NSArray class], [NSString class],
                               [NSNumber class], [NSData class], [NSDate class], nil];
        _userInfo = [[coder decodeObjectOfClasses:plistClasses forKey:@"NSExtensionItemUserInfoKey"] copy];
    }
    return self;
}

@end
