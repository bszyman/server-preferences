//
//  GroupsViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "GroupsViewController.h"

@interface GroupsViewController ()

@end

@implementation GroupsViewController

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    
    if (self) {
        self.moduleTitle = @"Groups";
        self.moduleKey = @"groups";
        self.status = 0;
    }
    
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do view setup here.
}

- (BOOL)allowsConfiguration
{
    return YES;
}

@end
