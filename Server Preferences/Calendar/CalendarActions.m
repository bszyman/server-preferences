//
//  CalendarActions.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/22/21.
//

#import "CalendarActions.h"
#import "Models/CalendarViewModel.h"

@implementation CalendarActions

@interface CalendarActions ()

// - (SPSSHClient *)defaultClient;
- (void)runCommands:(NSArray<NSString *> *)commands
        usingClient:(SPSSHClient *)client
         completion:(void (^)(NSError * _Nullable error))completion;

@end

- (void)applyConfiguration: (CalendarViewModel *)configuration
     withCompletionHandler: (void (^)(NSString *, NSError *))completionHandler
{
    dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
    
    dispatch_async(queue, ^{

    });
}

- (void)startService //pass in session
{

}

- (void)stopService //pass in session
{

}

- (void)applyConfiguration:(CalendarViewModel *)configuration //pass in session
{

}

@end
