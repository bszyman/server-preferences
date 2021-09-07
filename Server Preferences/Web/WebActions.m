//
//  WebActions.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "WebActions.h"
#import "WebViewModel.h"
#import "WebSiteModel.h"
#import <NMSSH/NMSSH.h>

@implementation WebActions

- (BOOL)saveConfiguration: (WebViewModel *)configuration
{
    // Convert Config object to JSON
    
    
    // Save Config File To Temporary Location
    
    // Upload
    
    // Apply/Restart Server
    return YES;
}

- (void)readConfigurationToViewModel
{
    dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
    
    dispatch_async(queue, ^{
        NMSSHSession *session = [NMSSHSession connectToHost:@"192.168.1.12"
                                               withUsername:@"root"];
        
        NSLog(@"Auth methods: %@", session.supportedAuthenticationMethods);
        
        if (session.isConnected) {
            [session authenticateByPassword:@"asdfgh1!"];
            
            if (session.isAuthorized) {
                NSLog(@"Auth Success");
            }
        }
        
        NSString *command = @"cat /usr/local/server_preferences/web.conf";
        
        NSError *error = nil;
        NSString *response = [session.channel execute:command error:&error];
        
        if (error != nil) {
            NSLog(@"%@", error);
        }
        
        NSLog(@"RESPONSE: %@", response);
        
        [session disconnect];
        
        //completionHandler(response, error);
    });
}

- (BOOL)resetConfigurationFromFile
{
    return YES;
}

- (void)setServiceStatus: (BOOL)status
   withCompletionHandler:(void (^)(NSString*, NSError*))completionHandler
{
    dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
    
    dispatch_async(queue, ^{
        NMSSHSession *session = [NMSSHSession connectToHost:@"192.168.1.12"
                                               withUsername:@"root"];
        
        NSLog(@"Auth methods: %@", session.supportedAuthenticationMethods);
        
        if (session.isConnected) {
            [session authenticateByPassword:@"asdfgh1!"];
            
            if (session.isAuthorized) {
                NSLog(@"Auth Success");
            }
        }
        
        NSString *command = @"";
        if (status) {
            command = @"service apache24 start";
        } else {
            command = @"service apache24 stop";
        }
        
        NSError *error = nil;
        NSString *response = [session.channel execute:command error:&error];
        
        if (error != nil) {
            NSLog(@"%@", error);
        }
        
        NSLog(@"RESPONSE: %@", response);
        
        [session disconnect];
        
        completionHandler(response, error);
    });
}

- (BOOL)addSite: (WebSiteModel *)website
{
    return YES;
}

- (BOOL)updateSite: (WebSiteModel *)website
{
    return YES;
}

- (BOOL)removeSite: (WebSiteModel *)website
{
    return YES;
}

@end
