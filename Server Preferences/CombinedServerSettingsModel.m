//
//  CombinedServerSettingsModel.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/6/21.
//

#import "CombinedServerSettingsModel.h"
#import "WebViewModel.h"
#import "DatabasesViewModel.h"
#import "SecurityViewModel.h"
#import "InformationViewModel.h"
#import "Calendar/Models/CalendarViewModel.h"
#import "Chat/Models/ChatViewModel.h"
#import "Certificates/Models/CertificatesViewModel.h"
#import "AddressBook/Models/AddressBookViewModel.h"

@implementation CombinedServerSettingsModel

+ (BOOL)supportsSecureCoding
{
    return YES;
}

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.web = [[WebViewModel alloc] init];
        self.database = [[DatabasesViewModel alloc] init];
        self.security = [[SecurityViewModel alloc] init];
        self.information = [[InformationViewModel alloc] init];
        self.calendar = [[CalendarViewModel alloc] init];
        self.chat = [[ChatViewModel alloc] init];
        self.certificates = [[CertificatesViewModel alloc] init];
        self.addressBook = [[AddressBookViewModel alloc] init];
    }
    
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super init];
    
    if (self) {
        if ([coder containsValueForKey:@"web"]) {
            self.web = [coder decodeObjectOfClass:[WebViewModel class] forKey:@"web"];
            
            if (self.web == nil) {
                self.web = [[WebViewModel alloc] init];
            }
        } else {
            self.web = [[WebViewModel alloc] init];
        }
        
        if ([coder containsValueForKey:@"database"]) {
            self.database = [coder decodeObjectOfClass:[DatabasesViewModel class] forKey:@"database"];
            
            if (self.database == nil) {
                self.database = [[DatabasesViewModel alloc] init];
            }
        } else {
            self.database = [[DatabasesViewModel alloc] init];
        }
        
        if ([coder containsValueForKey:@"security"]) {
            self.security = [coder decodeObjectOfClass:[SecurityViewModel class] forKey:@"security"];
            
            if (self.security == nil) {
                self.security = [[SecurityViewModel alloc] init];
            }
        } else {
            self.security = [[SecurityViewModel alloc] init];
        }
        
        
        if ([coder containsValueForKey:@"information"]) {
            self.information = [coder decodeObjectOfClass:[InformationViewModel class] forKey:@"information"];
            
            if (self.information == nil) {
                self.information = [[InformationViewModel alloc] init];
            }
        } else {
            self.information = [[InformationViewModel alloc] init];
        }
        
        if ([coder containsValueForKey:@"calendar"]) {
            self.calendar = [coder decodeObjectOfClass:[CalendarViewModel class]
                                                forKey:@"calendar"];
            
            if (self.calendar == nil) {
                self.calendar = [[CalendarViewModel alloc] init];
            }
        } else {
            self.calendar = [[CalendarViewModel alloc] init];
        }
        
        if ([coder containsValueForKey:@"chat"]) {
            self.chat = [coder decodeObjectOfClass:[ChatViewModel class]
                                            forKey:@"chat"];
            
            if (self.chat == nil) {
                self.chat = [[ChatViewModel alloc] init];
            }
        } else {
            self.chat = [[ChatViewModel alloc] init];
        }
            
        if ([coder containsValueForKey:@"certificates"]) {
            self.certificates = [coder decodeObjectOfClass:[CertificatesViewModel class]
                                                    forKey:@"certificates"];
            
            if (self.certificates == nil) {
                self.certificates = [[CertificatesViewModel alloc] init];
            }
        } else {
            self.certificates = [[CertificatesViewModel alloc] init];
        }
        
        if ([coder containsValueForKey:@"addressBook"]) {
            self.addressBook = [coder decodeObjectOfClass:[AddressBookViewModel class]
                                                   forKey:@"addressBook"];
            
            if (self.addressBook == nil) {
                self.addressBook = [[AddressBookViewModel alloc] init];
            }
        } else {
            self.addressBook = [[AddressBookViewModel alloc] init];
        }
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:self.web forKey:@"web"];
    [coder encodeObject:self.database forKey:@"database"];
    [coder encodeObject:self.security forKey:@"security"];
    [coder encodeObject:self.information forKey:@"information"];
    [coder encodeObject:self.calendar forKey:@"calendar"];
    [coder encodeObject:self.chat forKey:@"chat"];
    [coder encodeObject:self.certificates forKey:@"certificates"];
    [coder encodeObject:self.addressBook forKey:@"addressBook"];
}

@end
