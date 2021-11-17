//
//  DatabasesViewModel.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/11/21.
//

#import "DatabasesViewModel.h"

@implementation DatabasesViewModel

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.enableMysql = NO;
        self.enableMysqlConnections = NO;
        self.mysqlHost = @"127.0.0.1";
        self.mysqlPort = @"3306";
        self.mysqlUsername = @"mysqluser";

        self.enablePgsql = NO;
        self.enablePgsqlConnections = NO;
        self.pgsqlHost = @"127.0.0.1";
        self.pgsqlPort = @"5432";
        self.pgsqlUsername = @"pgsqluser";
    }
    
    return self;
}

+ (BOOL)supportsSecureCoding
{
    return YES;
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super init];
    
    if (self) {
        self.enableMysql = [coder decodeBoolForKey:@"enableMysql"];
        self.enableMysqlConnections = [coder decodeBoolForKey:@"enableMysqlConnections"];
        self.mysqlHost = [coder decodeObjectForKey:@"mysqlHost"];
        self.mysqlPort = [coder decodeObjectForKey:@"mysqlPort"];
        self.mysqlUsername = [coder decodeObjectForKey:@"mysqlUsername"];

        self.enablePgsql = [coder decodeBoolForKey:@"enablePgsql"];
        self.enablePgsqlConnections = [coder decodeBoolForKey:@"enablePgsqlConnections"];
        self.pgsqlHost = [coder decodeObjectForKey:@"pgsqlHost"];
        self.pgsqlPort = [coder decodeObjectForKey:@"pgsqlPort"];
        self.pgsqlUsername = [coder decodeObjectForKey:@"pgsqlUsername"];
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeBool:self.enableMysql forKey:@"enableMysql"];
    [coder encodeBool:self.enableMysqlConnections forKey:@"enableMysqlConnections"];
    [coder encodeObject:self.mysqlHost forKey:@"mysqlHost"];
    [coder encodeObject:self.mysqlPort forKey:@"mysqlPort"];
    [coder encodeObject:self.mysqlUsername forKey:@"mysqlUsername"];
    
    [coder encodeBool:self.enablePgsql forKey:@"enablePgsql"];
    [coder encodeBool:self.enablePgsqlConnections forKey:@"enablePgsqlConnections"];
    [coder encodeObject:self.pgsqlHost forKey:@"pgsqlHost"];
    [coder encodeObject:self.pgsqlPort forKey:@"pgsqlPort"];
    [coder encodeObject:self.pgsqlUsername forKey:@"pgsqlUsername"];
}

@end
