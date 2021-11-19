//
//  WebViewModel.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "WebViewModel.h"
#import "WebSiteModel.h"

@implementation WebViewModel

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.name = @"Web Server";
        self.serviceEnabled = NO;
        self.icon = @"";
        self.largeIcon = @"";

        self.serverHomePage = @"localhost";
        self.enableWikis = NO;
        self.enableCalendar = NO;
        self.enableBlogs = NO;
        self.enableWebmail = NO;

        self.websites = [[NSMutableArray alloc] initWithCapacity:20];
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
        self.serviceEnabled = [coder decodeBoolForKey:@"serviceEnabled"];
        self.serverHomePage = [coder decodeObjectForKey:@"serverHomepage"];
        self.enableWikis = [coder decodeBoolForKey:@"enableWikis"];
        self.enableCalendar = [coder decodeBoolForKey:@"enableCalendar"];
        self.enableBlogs = [coder decodeBoolForKey:@"enableBlogs"];
        self.enableWebmail = [coder decodeBoolForKey:@"enableWebmail"];
        
        NSArray *decodedWebsites = [coder decodeArrayOfObjectsOfClass:[WebSiteModel class] forKey:@"websites"];
        
        self.websites = [[NSMutableArray alloc] initWithArray:decodedWebsites];
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeBool:self.serviceEnabled forKey:@"serviceEnabled"];
    [coder encodeObject:self.serverHomePage forKey:@"serverHomepage"];
    [coder encodeBool:self.enableWikis forKey:@"enableWikis"];
    [coder encodeBool:self.enableCalendar forKey:@"enableCalendar"];
    [coder encodeBool:self.enableBlogs forKey:@"enableBlogs"];
    [coder encodeBool:self.enableWebmail forKey:@"enableWebmail"];
    [coder encodeObject:self.websites forKey:@"websites"];
}

@end
