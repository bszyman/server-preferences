//
//  CalendarActions.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/22/21.
//

#import <Foundation/Foundation.h>
@class CalendarViewModel;

NS_ASSUME_NONNULL_BEGIN

@interface CalendarActions : NSObject

- (void)applyConfiguration: (CalendarViewModel *)configuration
     withCompletionHandler: (void (^)(NSString *, NSError *))completionHandler;

@end

NS_ASSUME_NONNULL_END
