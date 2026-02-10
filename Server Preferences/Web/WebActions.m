//
//  WebActions.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "WebActions.h"
#import "WebViewModel.h"
#import "WebSiteModel.h"

@implementation WebActions

@interface WebActions ()

// - (SPSSHClient *)defaultClient;
// - (NSString *)cleanedStringFromOutput:(NSString *)output;

@end

- (void)applyConfiguration: (WebViewModel *)configuration
     withCompletionHandler: (void (^)(NSString *, NSError *))completionHandler
{
//    BFTask *saveConfiguration = [self setMysqlStatus:NO usingSession:nil];
//
//    [[saveConfiguration continueWithSuccessBlock:^id(BFTask *task) {
//
//    }] continueWithSuccessBlock:nil];
}

//- (void)readConfigurationToViewModel
//{
//    dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
//
//    dispatch_async(queue, ^{
//        NMSSHSession *session = [NMSSHSession connectToHost:@"192.168.1.11"
//                                               withUsername:@"root"];
//
//        NSLog(@"Auth methods: %@", session.supportedAuthenticationMethods);
//
//        if (session.isConnected) {
//            [session authenticateByPassword:@"asdfgh1!"];
//
//            if (session.isAuthorized) {
//                NSLog(@"Auth Success");
//            }
//        }
//
//        NSString *command = @"cat /usr/local/server_preferences/web.conf";
//
//        NSError *error = nil;
//        NSString *response = [session.channel execute:command error:&error];
//
//        if (error != nil) {
//            NSLog(@"%@", error);
//        }
//
//        NSLog(@"RESPONSE: %@", response);
//
//        [session disconnect];
//
//        //completionHandler(response, error);
//    });
//}
//
//- (BOOL)resetConfigurationFromFile
//{
//    return YES;
//}

- (void)setServiceStatus: (BOOL)status
   withCompletionHandler:(void (^)(NSString*, NSError*))completionHandler
{
    dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
    
    dispatch_async(queue, ^{
//        NMSSHSession *session = [NMSSHSession connectToHost:@"192.168.1.11"
//                                               withUsername:@"root"];
//
//        NSLog(@"Auth methods: %@", session.supportedAuthenticationMethods);
//
//        if (session.isConnected) {
//            [session authenticateByPassword:@"asdfgh1!"];
//
//            if (session.isAuthorized) {
//                NSLog(@"Auth Success");
//            }
//        }
//
//        NSString *command = @"";
//        if (status) {
//            command = @"service apache24 start";
//        } else {
//            command = @"service apache24 stop";
//        }
//
//        NSError *error = nil;
//        NSString *response = [session.channel execute:command error:&error];
//
//        if (error != nil) {
//            NSLog(@"%@", error);
//        }
//
//        NSLog(@"RESPONSE: %@", response);
//
//        [session disconnect];
//
//        completionHandler(response, error);
    });
}

- (void)fetchListOfIPAddressesUsingCompletionHandler:(void (^)(NSMutableArray *, NSError *))completionHandler
{
    dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
    
    dispatch_async(queue, ^{
//        NSMutableArray *ipAddresses = [[NSMutableArray alloc] initWithCapacity:30];
//
//        NMSSHSession *session = [NMSSHSession connectToHost:@"192.168.1.11"
//                                               withUsername:@"root"];
//
//        NSLog(@"Auth methods: %@", session.supportedAuthenticationMethods);
//
//        if (session.isConnected) {
//            [session authenticateByPassword:@"asdfgh1!"];
//
//            if (session.isAuthorized) {
//                NSLog(@"Auth Success");
//            }
//        }
//
//        NSString *command = @"ifconfig -l";
//
//        NSError *error = nil;
//        NSString *interfaces = [session.channel execute:command
//                                                  error:&error];
//
//        if (error != nil) {
//            NSLog(@"Error fetching interfaces. %@", error);
//        }
//
//        NSArray *interfacesList = [interfaces componentsSeparatedByString:@" "];
//
//        for (NSString *interface in interfacesList) {
//            NSString *normalizedInterface = [interface stringByReplacingOccurrencesOfString:@"\n"
//                                                                                 withString:@""];
//            NSString *ipListQueryCommand = [NSString stringWithFormat:@"ifconfig %@ | grep 'inet' | awk -F ' ' '{ print $2 }'", normalizedInterface];
//
//            NSError *ipError = nil;
//            NSString *foundIpAddresses = [session.channel execute:ipListQueryCommand
//                                                           error:&ipError];
//
//            if (ipError != nil) {
//                NSLog(@"Error fetching ip addresses for interface %@. %@", interface, ipError);
//            } else {
//                NSArray *foundIpAddresesList = [foundIpAddresses componentsSeparatedByString:@"\n"];
//
//                [ipAddresses addObjectsFromArray:foundIpAddresesList];
//            }
//        }
//
//        [session disconnect];
//
//        completionHandler(ipAddresses, error);
    });
}

// - (SPSSHClient *)defaultClient
// {
//     return [[SPSSHClient alloc] initWithHost:@"192.168.1.11"
//                                     username:@"root"
//                                         port:nil
//                                 identityFile:nil
//                          additionalArguments:nil];
// }
//
// - (NSString *)cleanedStringFromOutput:(NSString *)output
// {
//     NSString *cleaned = [output stringByReplacingOccurrencesOfString:@"\n" withString:@""];
//     return [cleaned stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
// }

@end
