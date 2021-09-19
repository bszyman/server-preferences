//
//  InformationActions.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/16/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface InformationActions : NSObject

- (void)fetchSystemInformation: (void(^)(NSDictionary *, NSError *))completionHandler;

@end

NS_ASSUME_NONNULL_END
