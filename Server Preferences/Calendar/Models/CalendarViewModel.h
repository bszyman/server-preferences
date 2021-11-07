//
//  CalendarViewModel.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/22/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface CalendarViewModel : NSObject <NSCoding, NSSecureCoding>

@property (assign) BOOL serviceEnabled;

@property (copy) NSString *webAddress;
@property (copy) NSString *emailSender;
@property (assign) BOOL enableTelemetery;

@property (copy) NSString *googleCalendarAPICredentials;

@property (copy) NSString *office365ClientId;
@property (copy) NSString *office365ClientSecret;

@property (copy) NSString *zoomClientId;
@property (copy) NSString *zoomClientSecret;

@end

NS_ASSUME_NONNULL_END
