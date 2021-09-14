//
//  DatabasePasswordResetModel.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/12/21.
//

#import "DatabasePasswordResetModel.h"

@implementation DatabasePasswordResetModel

- (BOOL)passwordsMatch
{
    return [self.password isEqualToString:self.confirmPassword];
}

- (void)resetForMysql
{
    self.password = @"";
    self.confirmPassword = @"";
    self.databaseType = Mysql;
}

- (void)resetForPgsql
{
    self.password = @"";
    self.confirmPassword = @"";
    self.databaseType = Pgsql;
}

@end
