//
//  InformationActions.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/16/21.
//

#import "InformationActions.h"
#import <NMSSH/NMSSH.h>
#import <Bolts/Bolts.h>

@implementation InformationActions

//- (void)applyConfiguration: (DatabasesViewModel *)configuration
//     withCompletionHandler: (void (^)(NSString *, NSError *))completionHandler
//{
////    BFTask *saveConfiguration = [self setMysqlStatus:NO usingSession:nil];
////
////    [[saveConfiguration continueWithSuccessBlock:^id(BFTask *task) {
////
////    }] continueWithSuccessBlock:nil];
//}

- (void)fetchSystemInformation: (void(^)(NSDictionary *, NSError *))completionHandler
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
        
        NSMutableDictionary *hwInfo = [[NSMutableDictionary alloc] init];
        
        BFTask *fetchModelInfo = [self fetchHardwareModelUsingSession:session];
        
        [[[[[[[fetchModelInfo continueWithSuccessBlock:^id(BFTask *task) {
            NSString *hwModel = (NSString *)task.result;
            [hwInfo setObject:hwModel forKey:@"hwModel"];
            
            NSLog(@"%@", hwModel);
            return [self fetchHardwareArchUsingSession:session];
        }] continueWithSuccessBlock:^id(BFTask *task) {
            NSString *hwArch = (NSString *)task.result;
            [hwInfo setObject:hwArch forKey:@"hwArch"];
            
            return [self fetchCpuCountUsingSession:session];
        }] continueWithSuccessBlock:^id(BFTask *task) {
            NSString *cpuCount = (NSString *)task.result;
            [hwInfo setObject:cpuCount forKey:@"cpuCount"];
            
            return [self fetchMemoryUsingSession:session];
        }] continueWithSuccessBlock:^id(BFTask *task) {
            NSNumber *memoryAsKb = (NSNumber *)task.result;
            [hwInfo setObject:memoryAsKb forKey:@"memoryAsKb"];
            
            return [self fetchOSVersionUsingSession:session];
        }] continueWithSuccessBlock:^id(BFTask *task) {
            NSString *osVersion = (NSString *)task.result;
            [hwInfo setObject:osVersion forKey:@"osVersion"];
            
            return [self fetchHostnameUsingSession:session];
        }] continueWithSuccessBlock:^id(BFTask *task) {
            NSString *hostname = (NSString *)task.result;
            [hwInfo setObject:hostname forKey:@"hostname"];
            
            return [self fetchUptime:session];
        }] continueWithBlock:^id(BFTask *task) {
            NSString *uptime = (NSString *)task.result;
            [hwInfo setObject:uptime forKey:@"uptime"];
            
            return nil;
        }];
        
        [session disconnect];
        
        completionHandler(hwInfo, nil);
    });
}

# pragma mark - Fetch Info Actions

- (BFTask *)fetchHardwareModelUsingSession:(NMSSHSession *)session
{
    BFTaskCompletionSource *taskSource = [BFTaskCompletionSource taskCompletionSource];
    
    NSString *command = @"sysctl -n hw.model";
    
    NSError *error = nil;
    NSString *result = [session.channel execute:command error:&error];
    NSString *resultCleaned = [result stringByReplacingOccurrencesOfString:@"\n" withString:@""];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    [taskSource setResult:resultCleaned];
    return taskSource.task;
}

- (BFTask *)fetchHardwareArchUsingSession:(NMSSHSession *)session
{
    BFTaskCompletionSource *taskSource = [BFTaskCompletionSource taskCompletionSource];
    
    NSString *command = @"sysctl -n hw.machine";
    
    NSError *error = nil;
    NSString *result = [session.channel execute:command error:&error];
    NSString *resultCleaned = [result stringByReplacingOccurrencesOfString:@"\n" withString:@""];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    [taskSource setResult:resultCleaned];
    return taskSource.task;
}

- (BFTask *)fetchCpuCountUsingSession:(NMSSHSession *)session
{
    BFTaskCompletionSource *taskSource = [BFTaskCompletionSource taskCompletionSource];
    
    NSString *command = @"sysctl -n hw.ncpu";
    
    NSError *error = nil;
    NSString *result = [session.channel execute:command error:&error];
    NSString *resultCleaned = [result stringByReplacingOccurrencesOfString:@"\n" withString:@""];
    NSInteger resultParsed = [resultCleaned integerValue];
    NSNumber *coreCount = [NSNumber numberWithInteger:resultParsed];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    [taskSource setResult:coreCount];
    return taskSource.task;
}

- (BFTask *)fetchMemoryUsingSession:(NMSSHSession *)session
{
    BFTaskCompletionSource *taskSource = [BFTaskCompletionSource taskCompletionSource];
    
    NSString *command = @"sysctl -n hw.realmem";
    
    NSError *error = nil;
    NSString *result = [session.channel execute:command error:&error];
    NSString *resultCleaned = [result stringByReplacingOccurrencesOfString:@"\n" withString:@""];
    NSInteger resultParsed = [resultCleaned integerValue];
    NSNumber *memoryAsKbytes = [NSNumber numberWithInteger:resultParsed];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    [taskSource setResult:memoryAsKbytes];
    return taskSource.task;
}

- (BFTask *)fetchOSVersionUsingSession:(NMSSHSession *)session
{
    BFTaskCompletionSource *taskSource = [BFTaskCompletionSource taskCompletionSource];
    
    NSString *command = @"uname -rs";
    
    NSError *error = nil;
    NSString *result = [session.channel execute:command error:&error];
    NSString *resultCleaned = [result stringByReplacingOccurrencesOfString:@"\n" withString:@""];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    [taskSource setResult:resultCleaned];
    return taskSource.task;
}

- (BFTask *)fetchHostnameUsingSession:(NMSSHSession *)session
{
    BFTaskCompletionSource *taskSource = [BFTaskCompletionSource taskCompletionSource];
    
    NSString *command = @"hostname";
    
    NSError *error = nil;
    NSString *result = [session.channel execute:command error:&error];
    NSString *resultCleaned = [result stringByReplacingOccurrencesOfString:@"\n" withString:@""];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    [taskSource setResult:resultCleaned];
    return taskSource.task;
}

- (BFTask *)fetchUptime:(NMSSHSession *)session
{
    BFTaskCompletionSource *taskSource = [BFTaskCompletionSource taskCompletionSource];
    
    NSString *command = @"uptime";
    
    NSError *error = nil;
    NSString *result = [session.channel execute:command error:&error];
    NSString *resultCleaned = [result stringByReplacingOccurrencesOfString:@"\n" withString:@""];
    
    NSArray *uptimeStrings = [resultCleaned componentsSeparatedByString:@","];
    NSString *uptimeString = [uptimeStrings firstObject];
    
    NSArray *uptimeNumericValues = [uptimeString componentsSeparatedByString:@" up "];
    NSString *uptimeNumericValue = [uptimeNumericValues objectAtIndex:1];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    [taskSource setResult:uptimeNumericValue];
    return taskSource.task;
}

@end
