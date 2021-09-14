//
//  CombinedServerSettingsModel.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/6/21.
//

#import <Foundation/Foundation.h>
@class  WebViewModel;
@class DatabasesViewModel;

NS_ASSUME_NONNULL_BEGIN

@interface CombinedServerSettingsModel : NSObject <NSCoding, NSSecureCoding>

@property (strong) WebViewModel *web;
@property (strong) DatabasesViewModel *database;

@end

NS_ASSUME_NONNULL_END
