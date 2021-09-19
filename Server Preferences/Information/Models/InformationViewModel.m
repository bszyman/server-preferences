//
//  InformationViewModel.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/16/21.
//

#import "InformationViewModel.h"
#import "InformationAlertsConfiguration.h"
#import "InformationRegistrationConfig.h"

@implementation InformationViewModel

+ (BOOL)supportsSecureCoding
{
    return YES;
}

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.computerName = @"Not Set";
        self.alertsConfig = [[InformationAlertsConfiguration alloc] init];
        self.registrationConfig = [[InformationRegistrationConfig alloc] init];
    }
    
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super init];
    
    if (self) {
        self.computerName = [coder decodeObjectForKey:@"computerName"];
        self.alertsConfig = [coder decodeObjectOfClass:[InformationAlertsConfiguration class] forKey:@"alertsConfig"];
        self.registrationConfig = [coder decodeObjectOfClass:[InformationRegistrationConfig class] forKey:@"registrationConfig"];
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:self.computerName forKey:@"computerName"];
    [coder encodeObject:self.alertsConfig forKey:@"alertsConfig"];
    [coder encodeObject:self.registrationConfig forKey:@"registrationConfig"];
}

@end
