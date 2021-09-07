//
//  WebSiteModel.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "WebSiteModel.h"

@implementation WebSiteModel

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.domainName = @"";
        self.ipAddress = @"";
        self.port = 80;
        self.siteFilesPath = @"";
        self.permissions = @"";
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
        self.domainName = [coder decodeObjectForKey:@"domainName"];
        self.ipAddress = [coder decodeObjectForKey:@"ipAddress"];
        self.port = [coder decodeIntegerForKey:@"port"];
        self.siteFilesPath = [coder decodeObjectForKey:@"siteFilesPath"];
        self.permissions = [coder decodeObjectForKey:@"permissions"];
        self.enabled = [coder decodeBoolForKey:@"enabled"];
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:self.domainName forKey:@"domainName"];
    [coder encodeObject:self.ipAddress forKey:@"ipAddress"];
    [coder encodeInteger:self.port forKey:@"port"];
    [coder encodeObject:self.siteFilesPath forKey:@"siteFilesPath"];
    [coder encodeObject:self.permissions forKey:@"permissions"];
    [coder encodeBool:self.enabled forKey:@"enabled"];
}

@end
