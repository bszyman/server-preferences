//
//  InformationAlertsConfiguration.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/18/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface InformationAlertsConfiguration : NSObject <NSCoding, NSSecureCoding>

@property (copy) NSString *alertsEmail;
@property (assign) BOOL lowDiskSpace;
@property (assign) BOOL softwareUpdatesAvailable;
@property (assign) BOOL certificateExpirationWarnings;
@property (assign) BOOL virusDetectedInIncomingEmail;

@end

NS_ASSUME_NONNULL_END
