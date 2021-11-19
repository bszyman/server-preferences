//
//  VpnViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "VpnViewController.h"

@interface VpnViewController ()

@end

@implementation VpnViewController

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    
    if (self) {
        self.moduleTitle = @"VPN";
        self.moduleKey = @"vpn";
        self.status = 0;
    }
    
    return self;
}

- (void)viewDidLoad
{
    [super viewDidLoad];
}

#pragma mark - Computed Properties

- (BOOL)allowsConfiguration
{
    return YES;
}


@end
