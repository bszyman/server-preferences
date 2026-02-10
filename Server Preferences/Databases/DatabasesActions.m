//
//  DatabasesActions.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/11/21.
//

#import "DatabasesActions.h"
#import "DatabasesViewModel.h"

@implementation DatabasesActions

@interface DatabasesActions ()

// - (SPSSHClient *)defaultClient;
- (void)setMysqlStatus:(BOOL)status usingClient:(SPSSHClient *)client completion:(void (^)(NSError * _Nullable error))completion;
- (void)setMysqlNetworkConnections:(BOOL)allowsNetworkConnections usingClient:(SPSSHClient *)client completion:(void (^)(NSError * _Nullable error))completion;
- (void)restartMysqlServiceUsingClient:(SPSSHClient *)client completion:(void (^)(NSError * _Nullable error))completion;
- (void)setPgsqlStatus:(BOOL)status usingClient:(SPSSHClient *)client completion:(void (^)(NSError * _Nullable error))completion;
- (void)setPgsqlNetworkConnections:(BOOL)allowsNetworkConnections usingClient:(SPSSHClient *)client completion:(void (^)(NSError * _Nullable error))completion;
- (void)restartPgsqlServiceUsingClient:(SPSSHClient *)client completion:(void (^)(NSError * _Nullable error))completion;

@end

- (void)applyConfiguration: (DatabasesViewModel *)configuration
     withCompletionHandler: (void (^)(NSString *, NSError *))completionHandler
{
//    BFTask *saveConfiguration = [self setMysqlStatus:NO usingSession:nil];
//    
//    [[saveConfiguration continueWithSuccessBlock:^id(BFTask *task) {
//            
//    }] continueWithSuccessBlock:nil];
}

- (void)resetPasswordForMysql:(void (^)(NSString *, NSError *))completionHandler
{
    
}

- (void)resetPasswordForPostgresql:(void (^)(NSString *, NSError *))completionHandler
{
    
}

// - (SPSSHClient *)defaultClient
// {
//     return [[SPSSHClient alloc] initWithHost:@"192.168.1.11"
//                                     username:@"root"
//                                         port:nil
//                                 identityFile:nil
//                          additionalArguments:nil];
// }

# pragma MARK Mysql Actions

- (void)setMysqlStatus:(BOOL)status  //pass in session
{
//    BFTaskCompletionSource *taskSource = [BFTaskCompletionSource taskCompletionSource];
//
//    // Set rc file
//    NSString *rcCommand = @"";
//    if (status) {
//        rcCommand = @"sysrc mysql_enable=YES";
//    } else {
//        rcCommand = @"sysrc mysql_enable=NO";
//    }
//
//    NSError *rcError = nil;
//    [session.channel execute:rcCommand error:&rcError];
//
//    if (rcError != nil) {
//        [taskSource setError:rcError];
//        return taskSource.task;
//    }
//
//    NSString *command = @"";
//    if (status) {
//        command = @"service mysql-server start";
//    } else {
//        command = @"service mysql-server stop";
//    }
//
//    NSError *error = nil;
//    [session.channel execute:command error:&error];
//
//    if (error != nil) {
//        [taskSource setError:error];
//        return taskSource.task;
//    }
//
//    [taskSource setResult:@""];
//    return taskSource.task;
}

- (void)setMysqlNetworkConnections:(BOOL)allowsNetworkConnections //pass in session
{
//    BFTaskCompletionSource *taskSource = [BFTaskCompletionSource taskCompletionSource];
//
//    NSString *command;
//    if (allowsNetworkConnections) {
//        command = @"sed -i .orig 's/^bind-address.*/bind-address=0.0.0.0/g' /usr/local/etc/mysql/conf.d/server.cnf";
//    } else {
//        command = @"sed -i .orig 's/^bind-address.*/bind-address=127.0.0.1/g' /usr/local/etc/mysql/conf.d/server.cnf";
//    }
//
//    NSError *error = nil;
//    [session.channel execute:command error:&error];
//
//    if (error != nil) {
//        [taskSource setError:error];
//        return taskSource.task;
//    }
//
//    [taskSource setResult:@""];
//    return taskSource.task;
}

- (void)restartMysqlServiceUsingSession //pass in session
{
//    BFTaskCompletionSource *taskSource = [BFTaskCompletionSource taskCompletionSource];
//
//    NSString *command= @"service mysql-server restart";
//
//    NSError *error = nil;
//    [session.channel execute:command error:&error];
//
//    if (error != nil) {
//        [taskSource setError:error];
//        return taskSource.task;
//    }
//
//    [taskSource setResult:@""];
//    return taskSource.task;
}

# pragma MARK Pgsql Actions

- (BOOL)setPgsqlStatus:(BOOL)status  //pass in session
{
    // Set rc file
//    NSString *rcCommand = @"";
//    if (status) {
//        rcCommand = @"sysrc postgresql_enable=YES";
//    } else {
//        rcCommand = @"sysrc postgresql_enable=NO";
//    }
//
//    NSError *rcError = nil;
//    [session.channel execute:rcCommand error:&rcError];
//
//    if (rcError != nil) {
//        NSLog(@"%@", rcError);
//        return NO;
//    }
//
//    NSString *command = @"";
//    if (status) {
//        command = @"service postgresql start";
//    } else {
//        command = @"service postgresql stop";
//    }
//
//    NSError *error = nil;
//    [session.channel execute:command error:&error];
//
//    if (error != nil) {
//        NSLog(@"%@", error);
//        return NO;
//    }
    
    return YES;
}

- (BOOL)setPgsqlNetworkConnections:(BOOL)allowsNetworkConnections //pass in session
{
//    NSString *command;
//    if (allowsNetworkConnections) {
//        command = @"sed -i .orig 's/^listen_addresses.*/listen_addresses = '*'/g' /var/db/postgres/data14/postgresql.conf";
//    } else {
//        command = @"sed -i .orig 's/^listen_addresses.*/listen_addresses = 'localhost'/g' /var/db/postgres/data14/postgresql.conf";
//    }
//
//    NSError *error = nil;
//    [session.channel execute:command error:&error];
//
//    if (error != nil) {
//        NSLog(@"%@", error);
//        return NO;
//    }
    
    return YES;
}

- (BOOL)restartPgsqlServiceUsingSession //pass in session
{
//    NSString *command= @"service postgresql restart";
//
//    NSError *error = nil;
//    [session.channel execute:command error:&error];
//
//    if (error != nil) {
//        NSLog(@"%@", error);
//        return NO;
//    }
    
    return YES;
}

@end
