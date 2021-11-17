//
//  CertificateModel.m
//  Server Preferences
//
//  Created by Ben Szymanski on 11/15/21.
//

#import "CertificateModel.h"

@implementation CertificateModel

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.domainName = @"";
    }
    
    return self;
}

#pragma mark - NSCoding/NSSecureCoding

+ (BOOL)supportsSecureCoding
{
    return YES;
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super init];
    
    if (self) {
        self.domainName = [coder decodeObjectForKey:@"domainName"];
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:self.domainName forKey:@"domainName"];
}

#pragma mark - Computed Properties

- (NSDate *)expiryDate
{
    return [NSDate dateWithTimeIntervalSinceNow:7776000.0];
}


@end
