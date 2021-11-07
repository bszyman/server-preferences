//
//  CalendarViewModel.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/22/21.
//

#import "CalendarViewModel.h"

@implementation CalendarViewModel

+ (BOOL)supportsSecureCoding
{
    return YES;
}

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.serviceEnabled = NO;
        self.webAddress = @"";
        self.emailSender = @"";
        self.enableTelemetery = YES;
        self.googleCalendarAPICredentials = @"";
        self.office365ClientId = @"";
        self.office365ClientSecret = @"";
        self.zoomClientId = @"";
        self.zoomClientSecret = @"";
    }
    
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super init];
    
    if (self) {
        self.serviceEnabled = [coder decodeBoolForKey:@"serviceEnabled"];
        self.webAddress = [coder decodeObjectForKey:@"webAddress"];
        self.emailSender = [coder decodeObjectForKey:@"emailSender"];
        self.enableTelemetery = [coder decodeBoolForKey:@"enableTelemetery"];
        self.googleCalendarAPICredentials = [coder decodeObjectForKey:@"googleCalendarAPICredentials"];
        self.office365ClientId = [coder decodeObjectForKey:@"office365ClientId"];
        self.office365ClientSecret = [coder decodeObjectForKey:@"office365ClientSecret"];
        self.zoomClientId = [coder decodeObjectForKey:@"zoomClientId"];
        self.zoomClientSecret = [coder decodeObjectForKey:@"zoomClientSecret"];
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeBool:self.serviceEnabled
               forKey:@"serviceEnabled"];
    [coder encodeObject:self.webAddress
                 forKey:@"webAddress"];
    [coder encodeObject:self.emailSender
                 forKey:@"emailSender"];
    [coder encodeBool:self.enableTelemetery
               forKey:@"enableTelemetery"];
    [coder encodeObject:self.googleCalendarAPICredentials
                 forKey:@"googleCalendarAPICredentials"];
    [coder encodeObject:self.office365ClientId
                 forKey:@"office365ClientId"];
    [coder encodeObject:self.office365ClientSecret
                 forKey:@"office365ClientSecret"];
    [coder encodeObject:self.zoomClientId
                 forKey:@"zoomClientId"];
    [coder encodeObject:self.zoomClientSecret
                 forKey:@"zoomClientSecret"];
}

@end
