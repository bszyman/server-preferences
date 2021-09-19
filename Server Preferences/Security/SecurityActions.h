//
//  SecurityActions.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/14/21.
//

#import <Foundation/Foundation.h>
@class SecurityViewModel;

NS_ASSUME_NONNULL_BEGIN

@interface SecurityActions : NSObject

- (void)applyConfiguration: (SecurityViewModel *)configuration
     withCompletionHandler: (void (^)(NSString *, NSError *))completionHandler;

@end

NS_ASSUME_NONNULL_END
