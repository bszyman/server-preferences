//
//  CertificatesViewModel.m
//  Server Preferences
//
//  Created by Ben Szymanski on 11/15/21.
//

#import "CertificatesViewModel.h"
#import "CertificateModel.h"

@implementation CertificatesViewModel

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.certificates = [[NSMutableArray alloc] initWithCapacity:10];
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
        NSArray *certificates = [coder decodeArrayOfObjectsOfClass:[CertificateModel class] forKey:@"certificates"];
        
        self.certificates = [[NSMutableArray alloc] initWithArray:certificates];
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeObject:self.certificates forKey:@"certificates"];
}


@end
