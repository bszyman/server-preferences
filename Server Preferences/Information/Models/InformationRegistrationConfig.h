//
//  InformationRegistrationConfig.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/18/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface InformationRegistrationConfig : NSObject <NSCoding, NSSecureCoding>

@property (copy) NSString *registeredTo;
@property (copy) NSString *organization;

@end

NS_ASSUME_NONNULL_END
