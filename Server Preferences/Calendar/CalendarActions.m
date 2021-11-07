//
//  CalendarActions.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/22/21.
//

#import "CalendarActions.h"
#import "Models/CalendarViewModel.h"
#import <NMSSH/NMSSH.h>
#import <Bolts/Bolts.h>

@implementation CalendarActions

- (void)applyConfiguration: (CalendarViewModel *)configuration
     withCompletionHandler: (void (^)(NSString *, NSError *))completionHandler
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
        
        
//        BFTask *fetchModelInfo = [self fetchHardwareModelUsingSession:session];
//
//        [[[[[[fetchModelInfo continueWithSuccessBlock:^id(BFTask *task) {
//            NSString *hwModel = (NSString *)task.result;
//            [hwInfo setObject:hwModel forKey:@"hwModel"];
//
//            NSLog(@"%@", hwModel);
//            return [self fetchHardwareArchUsingSession:session];
//        }] continueWithSuccessBlock:^id(BFTask *task) {
//            NSString *hwArch = (NSString *)task.result;
//            [hwInfo setObject:hwArch forKey:@"hwArch"];
//
//            return [self fetchCpuCountUsingSession:session];
//        }] continueWithSuccessBlock:^id(BFTask *task) {
//            NSString *cpuCount = (NSString *)task.result;
//            [hwInfo setObject:cpuCount forKey:@"cpuCount"];
//
//            return [self fetchMemoryUsingSession:session];
//        }] continueWithSuccessBlock:^id(BFTask *task) {
//            NSNumber *memoryAsKb = (NSNumber *)task.result;
//            [hwInfo setObject:memoryAsKb forKey:@"memoryAsKb"];
//
//            return [self fetchOSVersionUsingSession:session];
//        }] continueWithSuccessBlock:^id(BFTask *task) {
//            NSString *osVersion = (NSString *)task.result;
//            [hwInfo setObject:osVersion forKey:@"osVersion"];
//
//            return [self fetchHostnameUsingSession:session];
//        }] continueWithSuccessBlock:^id(BFTask *task) {
//            NSString *hostname = (NSString *)task.result;
//            [hwInfo setObject:hostname forKey:@"hostname"];
//
//            return nil;
//        }];
//
        [session disconnect];
        
        completionHandler(nil, nil);
    });
}

- (BFTask *)startService:(NMSSHSession *)session
{
    BFTaskCompletionSource *taskSource = [BFTaskCompletionSource taskCompletionSource];
    NSError *error = nil;
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    [taskSource setResult:@""];
    return taskSource.task;
}

- (BFTask *)stopService:(NMSSHSession *)session
{
    BFTaskCompletionSource *taskSource = [BFTaskCompletionSource taskCompletionSource];
    NSError *error = nil;
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    [taskSource setResult:@""];
    return taskSource.task;
}

- (BFTask *)applyConfiguration:(CalendarViewModel *)configuration
                  usingSession:(NMSSHSession *)session
{
    BFTaskCompletionSource *taskSource = [BFTaskCompletionSource taskCompletionSource];
    NSError *error = nil;
    
    // Set BASE_URL
    
    NSString *setBaseUrlCommand = [NSString stringWithFormat:@"sed -i .orig 's/^BASE_URL.*/BASE_URL=%@/g' /usr/local/calendso/.env", configuration.webAddress];
    
    [session.channel execute:setBaseUrlCommand
                       error:&error];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    // Set NEXT_PUBLIC_TELEMETRY_KEY
    
    NSString *setTelemeteryCommand = @"";
    if (configuration.enableTelemetery) {
        setTelemeteryCommand = @"sed -i .orig 's/^NEXT_PUBLIC_TELEMETRY_KEY.*/NEXT_PUBLIC_TELEMETRY_KEY=js.2pvs2bbpqq1zxna97wcml.oi2jzirnbj1ev4tc57c5r/g' /usr/local/calendso/.env";
    } else {
        setTelemeteryCommand = @"sed -i .orig 's/^NEXT_PUBLIC_TELEMETRY_KEY.*/NEXT_PUBLIC_TELEMETRY_KEY=/g' /usr/local/calendso/.env";
    }
    
    [session.channel execute:setTelemeteryCommand
                       error:&error];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    // Set MS_GRAPH_CLIENT_ID
    
    NSString *setMsClientIdCommand = [NSString stringWithFormat:@"sed -i .orig 's/^MS_GRAPH_CLIENT_ID.*/MS_GRAPH_CLIENT_ID=%@/g' /usr/local/calendso/.env", configuration.office365ClientId];
    
    [session.channel execute:setMsClientIdCommand
                       error:&error];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    // Set MS_GRAPH_CLIENT_SECRET
    
    NSString *setMsClientSecretCommand = [NSString stringWithFormat:@"sed -i .orig 's/^MS_GRAPH_CLIENT_SECRET.*/MS_GRAPH_CLIENT_SECRET=%@/g' /usr/local/calendso/.env", configuration.office365ClientSecret];
    
    [session.channel execute:setMsClientSecretCommand
                       error:&error];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    // Set ZOOM_CLIENT_ID
    
    NSString *setZoomClientIdCommand = [NSString stringWithFormat:@"sed -i .orig 's/^ZOOM_CLIENT_ID.*/ZOOM_CLIENT_ID=%@/g' /usr/local/calendso/.env", configuration.zoomClientId];
    
    [session.channel execute:setZoomClientIdCommand
                       error:&error];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    // Set ZOOM_CLIENT_SECRET
    
    NSString *setZoomClientSecretCommand = [NSString stringWithFormat:@"sed -i .orig 's/^ZOOM_CLIENT_SECRET.*/ZOOM_CLIENT_SECRET=%@/g' /usr/local/calendso/.env", configuration.zoomClientSecret];
    
    [session.channel execute:setZoomClientSecretCommand
                       error:&error];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    // Set EMAIL_FROM
    
    NSString *setEmailFromCommand = [NSString stringWithFormat:@"sed -i .orig 's/^EMAIL_FROM.*/EMAIL_FROM=%@/g' /usr/local/calendso/.env", configuration.emailSender];
    
    [session.channel execute:setEmailFromCommand
                       error:&error];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    // Set GOOGLE_API_CREDENTIALS
    
    NSString *setGoogleApiCommand = [NSString stringWithFormat:@"sed -i .orig 's/^GOOGLE_API_CREDENTIALS.*/GOOGLE_API_CREDENTIALS=%@/g' /usr/local/calendso/.env", configuration.googleCalendarAPICredentials];
    
    [session.channel execute:setGoogleApiCommand
                       error:&error];
    
    if (error != nil) {
        [taskSource setError:error];
        return taskSource.task;
    }
    
    [taskSource setResult:@""];
    return taskSource.task;
}

@end
