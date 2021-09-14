//
//  DatabasesViewModel.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/11/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface DatabasesViewModel : NSObject <NSCoding, NSSecureCoding>

@property (assign) BOOL enableMysql;
@property (assign) BOOL enableMysqlConnections;
@property (strong) NSString *mysqlHost;
@property (strong) NSString *mysqlPort;
@property (strong) NSString *mysqlUsername;

@property (assign) BOOL enablePgsql;
@property (assign) BOOL enablePgsqlConnections;
@property (strong) NSString *pgsqlHost;
@property (strong) NSString *pgsqlPort;
@property (strong) NSString *pgsqlUsername;

@end

NS_ASSUME_NONNULL_END
