//
//  DatabasePasswordResetModel.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/12/21.
//

#import <Foundation/Foundation.h>

typedef NS_ENUM(NSUInteger, DatabaseTypes) {
    Mysql,
    Pgsql
};

NS_ASSUME_NONNULL_BEGIN

@interface DatabasePasswordResetModel : NSObject

@property (strong) NSString *password;
@property (strong) NSString *confirmPassword;
@property (assign) enum DatabaseTypes databaseType;

- (BOOL)passwordsMatch;
- (void)resetForMysql;
- (void)resetForPgsql;

@end

NS_ASSUME_NONNULL_END
