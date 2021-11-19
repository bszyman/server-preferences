//
//  ChatViewModel.m
//  Server Preferences
//
//  Created by Ben Szymanski on 11/14/21.
//

#import "ChatViewModel.h"

@implementation ChatViewModel

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.serviceEnabled = NO;
        self.webClientAddress = @"";
        self.enableMessageIndexing = NO;
        self.showUserPresence = NO;
        self.enableRetentionLimits = NO;
        self.retentionLimitFrom = @"";
        self.retentionLimitTo = @"";

        self.allowGuestAccess = NO;
        self.enhancedPrivacy = YES;
    }
    
    return self;
}

+ (BOOL)supportsSecureCoding
{
    return YES;
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super init];
    
    if (self) {
        self.serviceEnabled = [coder decodeBoolForKey:@"serviceEnabled"];
        self.webClientAddress = [coder decodeObjectForKey:@"webClientAddress"];
        self.enableMessageIndexing = [coder decodeBoolForKey:@"enableMessageIndexing"];
        self.showUserPresence = [coder decodeBoolForKey:@"showUserPresence"];
        self.enableRetentionLimits = [coder decodeBoolForKey:@"enableRetentionLimits"];
        
        self.retentionLimitFrom = [coder decodeObjectForKey:@"retentionLimitFrom"];
        self.retentionLimitTo = [coder decodeObjectForKey:@"retentionLimitTo"];
        
        self.allowGuestAccess = [coder decodeBoolForKey:@"allowGuestAccess"];
        self.enhancedPrivacy = [coder decodeBoolForKey:@"enhancedPrivacy"];
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeBool:self.serviceEnabled
               forKey:@"serviceEnabled"];
    [coder encodeObject:self.webClientAddress
                 forKey:@"webClientAddress"];
    [coder encodeBool:self.enableMessageIndexing
               forKey:@"enableMessageIndexing"];
    [coder encodeBool:self.showUserPresence
               forKey:@"showUserPresence"];
    [coder encodeBool:self.enableRetentionLimits
               forKey:@"enableRetentionLimits"];
    
    [coder encodeObject:self.retentionLimitFrom
                 forKey:@"retentionLimitFrom"];
    [coder encodeObject:self.retentionLimitTo
                 forKey:@"retentionLimitTo"];
    
    [coder encodeBool:self.allowGuestAccess
               forKey:@"allowGuestAccess"];
    [coder encodeBool:self.enhancedPrivacy
               forKey:@"enhancedPrivacy"];
}


@end
