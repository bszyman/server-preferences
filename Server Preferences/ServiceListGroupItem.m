//
//  ServiceListGroupItem.m
//  Server Preferences
//
//  Created by Ben Szymanski on 11/7/21.
//

#import "ServiceListGroupItem.h"

@implementation ServiceListGroupItem

- (instancetype)init
{
    self = [super init];
    
    if (self) {
        self.moduleKey = @"new-item";
        self.moduleTitle = @"New Item";
        self.isLeaf = YES;
    }
    
    return self;
}

@end
