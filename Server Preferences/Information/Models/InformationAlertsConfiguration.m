//
//  InformationAlertsConfiguration.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/18/21.
//

#import "InformationAlertsConfiguration.h"

@implementation InformationAlertsConfiguration

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.alertsEmail = @"";
        self.lowDiskSpace = NO;
        self.softwareUpdatesAvailable = NO;
        self.certificateExpirationWarnings = NO;
        self.virusDetectedInIncomingEmail = NO;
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
        self.alertsEmail = [coder decodeObjectForKey:@"alertsEmail"];
        self.lowDiskSpace = [coder decodeBoolForKey:@"lowDiskSpace"];
        self.softwareUpdatesAvailable = [coder decodeBoolForKey:@"softwareUpdatesAvailable"];
        self.certificateExpirationWarnings = [coder decodeBoolForKey:@"certificateExpirationWarnings"];
        self.virusDetectedInIncomingEmail = [coder decodeBoolForKey:@"virusDetectedInIncomingEmail"];
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:self.alertsEmail forKey:@"alertsEmail"];
    [coder encodeBool:self.lowDiskSpace forKey:@"lowDiskSpace"];
    [coder encodeBool:self.softwareUpdatesAvailable
               forKey:@"softwareUpdatesAvailable"];
    [coder encodeBool:self.certificateExpirationWarnings
               forKey:@"certificateExpirationWarnings"];
    [coder encodeBool:self.virusDetectedInIncomingEmail
               forKey:@"virusDetectedInIncomingEmail"];
}

@end
