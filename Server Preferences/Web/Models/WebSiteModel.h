//
//  WebSiteModel.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface WebSiteModel : NSObject <NSCoding, NSSecureCoding>

@property (strong) NSString *domainName;
@property (strong) NSString *ipAddress;
@property (strong) NSString *certificate;
@property (assign) NSInteger port;
@property (strong) NSString *siteFilesPath;
@property (strong) NSString *permissions;
@property (assign) BOOL enabled;

- (NSString *)autoPath;

@end

NS_ASSUME_NONNULL_END
