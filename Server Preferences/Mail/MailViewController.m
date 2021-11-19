//
//  MailViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "MailViewController.h"

@interface MailViewController ()

@end

@implementation MailViewController

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    
    if (self) {
        self.moduleTitle = @"Mail";
        self.moduleKey = @"mail";
        self.status = 0;
    }
    
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do view setup here.
}

#pragma mark - Computed Properties

- (BOOL)allowsConfiguration
{
    return YES;
}

@end
