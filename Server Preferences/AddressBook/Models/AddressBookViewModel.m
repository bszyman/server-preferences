//
//  AddressBookViewModel.m
//  Server Preferences
//
//  Created by Ben Szymanski on 11/19/21.
//

#import "AddressBookViewModel.h"

@implementation AddressBookViewModel

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.serviceEnabled = NO;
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
        self.serviceEnabled = [coder decodeBoolForKey:@"serviceEnabled"];
    }
    
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder
{
    [coder encodeBool:self.serviceEnabled
               forKey:@"serviceEnabled"];
}

@end
