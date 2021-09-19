//
//  SecurityViewModel.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/14/21.
//

#import "SecurityViewModel.h"
#import "SecurityService.h"

@implementation SecurityViewModel

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.name = @"Security";
        self.active = NO;
        self.icon = @"";
        self.largeIcon = @"";
        
        self.serviceList = [[NSMutableArray alloc] initWithCapacity:10];
        
        SecurityService *contactsService = [[SecurityService alloc] init];
        contactsService.serviceName = @"Contacts";
        contactsService.ports = [[NSMutableArray alloc] initWithObjects:@0, nil];
        contactsService.enabled = NO;
        
        [self.serviceList addObject:contactsService];
        
        SecurityService *fileService = [[SecurityService alloc] init];
        fileService.serviceName = @"File Sharing";
        fileService.ports = [[NSMutableArray alloc] initWithObjects:@143, @548, nil];
        fileService.enabled = NO;
        
        [self.serviceList addObject:fileService];
        
        SecurityService *calendarService = [[SecurityService alloc] init];
        calendarService.serviceName = @"Calendar";
        calendarService.ports = [[NSMutableArray alloc] initWithObjects:@0, nil];
        calendarService.enabled = NO;
        
        [self.serviceList addObject:calendarService];
        
        SecurityService *mailService = [[SecurityService alloc] init];
        mailService.serviceName = @"Mail";
        mailService.ports = [[NSMutableArray alloc] initWithObjects:@143, @993, @25, @465, nil];
        mailService.enabled = NO;
        
        [self.serviceList addObject:mailService];
        
        SecurityService *screenSharingService = [[SecurityService alloc] init];
        screenSharingService.serviceName = @"Screen Sharing";
        screenSharingService.ports = [[NSMutableArray alloc] initWithObjects:@5900, nil];
        screenSharingService.enabled = NO;
        
        [self.serviceList addObject:screenSharingService];
        
        SecurityService *vpnService = [[SecurityService alloc] init];
        vpnService.serviceName = @"VPN";
        vpnService.ports = [[NSMutableArray alloc] initWithObjects:@500, @4500, nil];
        vpnService.enabled = NO;
        
        [self.serviceList addObject:vpnService];
        
        SecurityService *webService = [[SecurityService alloc] init];
        webService.serviceName = @"Web";
        webService.ports = [[NSMutableArray alloc] initWithObjects:@80, @443, nil];
        webService.enabled = NO;
        
        [self.serviceList addObject:webService];
        
        SecurityService *mysqlService = [[SecurityService alloc] init];
        mysqlService.serviceName = @"MySQL";
        mysqlService.ports = [[NSMutableArray alloc] initWithObjects:@3306, nil];
        mysqlService.enabled = NO;
        
        [self.serviceList addObject:mysqlService];
        
        SecurityService *pgsqlService = [[SecurityService alloc] init];
        pgsqlService.serviceName = @"PostgreSQL";
        pgsqlService.ports = [[NSMutableArray alloc] initWithObjects:@5432, nil];
        pgsqlService.enabled = NO;
        
        [self.serviceList addObject:pgsqlService];
        
        SecurityService *otherService = [[SecurityService alloc] init];
        otherService.serviceName = @"Other";
        otherService.ports = [[NSMutableArray alloc] initWithObjects:@0, nil];
        otherService.enabled = NO;
        
        [self.serviceList addObject:otherService];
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
        self.active = [coder decodeBoolForKey:@"active"];
        
        NSArray *decodedServices = [coder decodeArrayOfObjectsOfClass:[SecurityService class] forKey:@"serviceList"];
        
        self.serviceList = [[NSMutableArray alloc] initWithArray:decodedServices];
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeBool:self.active forKey:@"active"];
    [coder encodeObject:self.serviceList forKey:@"serviceList"];
}

@end
