//
//  FileSharingViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "FileSharingViewController.h"

@interface FileSharingViewController ()

@end

@implementation FileSharingViewController

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    
    if (self) {
        self.moduleTitle = @"File Sharing";
        self.moduleKey = @"file-sharing";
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
