//
//  ChatViewModel.h
//  Server Preferences
//
//  Created by Ben Szymanski on 11/14/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface ChatViewModel : NSObject <NSCoding, NSSecureCoding>

@property (assign) BOOL serviceEnabled;

@property (copy) NSString *webClientAddress;
@property (assign) BOOL enableMessageIndexing;
@property (assign) BOOL showUserPresence;
@property (assign) BOOL enableRetentionLimits;
@property (copy) NSString *retentionLimitFrom;
@property (copy) NSString *retentionLimitTo;

@property (assign) BOOL allowGuestAccess;
@property (assign) BOOL enhancedPrivacy;

@end

NS_ASSUME_NONNULL_END
