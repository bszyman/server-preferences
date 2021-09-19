//
//  InformationViewModel.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/16/21.
//

#import <Foundation/Foundation.h>
@class InformationAlertsConfiguration;
@class InformationRegistrationConfig;

NS_ASSUME_NONNULL_BEGIN

@interface InformationViewModel : NSObject <NSCoding, NSSecureCoding>

@property (copy) NSString *computerName;

@property (strong) InformationAlertsConfiguration *alertsConfig;
@property (strong) InformationRegistrationConfig *registrationConfig;

@end

NS_ASSUME_NONNULL_END
