//
//  CombinedServerSettingsModel.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/6/21.
//

#import "CombinedServerSettingsModel.h"
#import "WebViewModel.h"
#import "DatabasesViewModel.h"

@implementation CombinedServerSettingsModel

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.web = [[WebViewModel alloc] init];
        self.database = [[DatabasesViewModel alloc] init];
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
        self.web = [coder decodeObjectOfClass:[WebViewModel class] forKey:@"web"];
        self.database = [coder decodeObjectOfClass:[DatabasesViewModel class] forKey:@"database"];
        
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:self.web forKey:@"web"];
    [coder encodeObject:self.database forKey:@"database"];
}

@end
