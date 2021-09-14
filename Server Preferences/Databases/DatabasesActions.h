//
//  DatabasesActions.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/11/21.
//

#import <Foundation/Foundation.h>
@class DatabasesViewModel;

NS_ASSUME_NONNULL_BEGIN

@interface DatabasesActions : NSObject

- (void)applyConfiguration: (DatabasesViewModel *)configuration
     withCompletionHandler: (void (^)(NSString *, NSError *))completionHandler;
- (void)resetPasswordForMysql:(void (^)(NSString *, NSError *))completionHandler;
- (void)resetPasswordForPostgresql:(void (^)(NSString *, NSError *))completionHandler;

@end

NS_ASSUME_NONNULL_END
