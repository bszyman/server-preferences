//
//  SecurityViewModel.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/14/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SecurityViewModel : NSObject <NSCoding, NSSecureCoding>

@property (strong) NSString *name;
@property (assign) BOOL active;
@property (strong) NSString *icon;
@property (strong) NSString *largeIcon;

@property (strong) NSMutableArray *serviceList;

@end

NS_ASSUME_NONNULL_END
