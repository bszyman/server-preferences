//
//  WebActions.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import <Foundation/Foundation.h>
@class WebViewModel;
@class WebSiteModel;

NS_ASSUME_NONNULL_BEGIN

@interface WebActions : NSObject

- (void)applyConfiguration: (WebViewModel *)configuration
     withCompletionHandler: (void (^)(NSString *, NSError *))completionHandler;
- (void)setServiceStatus: (BOOL)status
   withCompletionHandler:(void (^)(NSString*, NSError*))completionHandler;
- (void)fetchListOfIPAddressesUsingCompletionHandler:(void (^)(NSMutableArray *, NSError *))completionHandler;

@end

NS_ASSUME_NONNULL_END
