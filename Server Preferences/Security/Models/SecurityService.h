//
//  SecurityService.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/14/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SecurityService : NSObject <NSCoding, NSSecureCoding>

@property (copy) NSString *serviceName;
@property (copy) NSMutableArray *ports;
@property (copy) NSString *serviceIconName;
@property (assign) BOOL enabled;

@end

NS_ASSUME_NONNULL_END
