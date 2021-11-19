//
//  CombinedServerSettingsModel.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/6/21.
//

#import <Foundation/Foundation.h>
@class WebViewModel;
@class DatabasesViewModel;
@class SecurityViewModel;
@class InformationViewModel;
@class CalendarViewModel;
@class ChatViewModel;
@class CertificatesViewModel;
@class AddressBookViewModel;

NS_ASSUME_NONNULL_BEGIN

@interface CombinedServerSettingsModel : NSObject <NSCoding, NSSecureCoding>

@property (strong) WebViewModel *web;
@property (strong) DatabasesViewModel *database;
@property (strong) SecurityViewModel *security;
@property (strong) InformationViewModel *information;
@property (strong) CalendarViewModel *calendar;
@property (strong) ChatViewModel *chat;
@property (strong) CertificatesViewModel *certificates;
@property (strong) AddressBookViewModel *addressBook;

@end

NS_ASSUME_NONNULL_END
