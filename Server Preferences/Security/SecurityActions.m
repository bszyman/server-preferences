//
//  SecurityActions.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/14/21.
//

#import "SecurityActions.h"
#import "SecurityViewModel.h"

@implementation SecurityActions

- (void)applyConfiguration: (SecurityViewModel *)configuration
     withCompletionHandler: (void (^)(NSString *, NSError *))completionHandler
{
//    BFTask *saveConfiguration = [self setMysqlStatus:NO usingSession:nil];
//
//    [[saveConfiguration continueWithSuccessBlock:^id(BFTask *task) {
//
//    }] continueWithSuccessBlock:nil];
}

@end
