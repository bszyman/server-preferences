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

- (BOOL)saveConfiguration: (WebViewModel *)configuration;
- (void)readConfigurationToViewModel;
- (BOOL)resetConfigurationFromFile;
- (void)setServiceStatus: (BOOL)status
   withCompletionHandler:(void (^)(NSString*, NSError*))completionHandler;
- (BOOL)addSite: (WebSiteModel *)website;
- (BOOL)updateSite: (WebSiteModel *)website;
- (BOOL)removeSite: (WebSiteModel *)website;

@end

NS_ASSUME_NONNULL_END
