//
//  LogsViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "LogsViewController.h"

@interface LogsViewController ()

@end

@implementation LogsViewController

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    
    if (self) {
        self.moduleTitle = @"Logs";
        self.moduleKey = @"logs";
        self.status = 0;
    }
    
    return self;
}

- (void)viewDidLoad
{
    [super viewDidLoad];
}

- (BOOL)allowsConfiguration
{
    return NO;
}


@end
