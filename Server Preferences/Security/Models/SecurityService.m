//
//  SecurityService.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/14/21.
//

#import "SecurityService.h"

@implementation SecurityService

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.serviceName = @"";
        self.ports = [[NSMutableArray alloc] initWithCapacity:3];
        self.serviceIconName = @"";
        self.enabled = NO;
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
        self.serviceName = [coder decodeObjectForKey:@"serviceName"];
        self.serviceIconName = [coder decodeObjectForKey:@"serviceIconName"];
        self.enabled = [coder decodeBoolForKey:@"enabled"];
        
        NSArray *ports = [coder decodeArrayOfObjectsOfClass:[NSNumber class]
                                                     forKey:@"ports"];
        self.ports = [[NSMutableArray alloc] initWithArray:ports];
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:self.serviceName forKey:@"serviceName"];
    [coder encodeObject:self.serviceIconName forKey:@"serviceIconName"];
    [coder encodeBool:self.enabled forKey:@"enabled"];
    
    [coder encodeObject:self.ports forKey:@"ports"];
}

@end
