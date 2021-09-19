//
//  InformationRegistrationConfig.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/18/21.
//

#import "InformationRegistrationConfig.h"

@implementation InformationRegistrationConfig

+ (BOOL)supportsSecureCoding
{
    return YES;
}

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.registeredTo = @"";
        self.organization = @"";
    }
    
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super init];
    
    if (self) {
        self.registeredTo = [coder decodeObjectForKey:@"registeredTo"];
        self.organization = [coder decodeObjectForKey:@"organization"];
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:self.registeredTo forKey:@"registeredTo"];
    [coder encodeObject:self.organization forKey:@"organization"];
}

@end
