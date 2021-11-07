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
#import "Calendar/CalendarViewController.h"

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
    }
    
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super init];
    
    if (self) {
        self.web = [coder decodeObjectOfClass:[WebViewModel class] forKey:@"web"];
        self.database = [coder decodeObjectOfClass:[DatabasesViewModel class] forKey:@"database"];
        self.security = [coder decodeObjectOfClass:[SecurityViewModel class] forKey:@"security"];
        
        if ([coder containsValueForKey:@"information"]) {
            self.information = [coder decodeObjectOfClass:[InformationViewModel class] forKey:@"information"];
        } else {
            self.information = [[InformationViewModel alloc] init];
        }
        
        self.calendar = [coder decodeObjectOfClass:[CalendarViewController class] forKey:@"calendar"];
        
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
}

@end
