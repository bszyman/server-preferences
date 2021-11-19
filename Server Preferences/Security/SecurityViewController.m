//
//  SecurityViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "SecurityViewController.h"
#import "Document.h"
#import "CombinedServerSettingsModel.h"
#import "SecurityViewModel.h"
#import "SecurityActions.h"

@interface SecurityViewController ()

@property (strong) Document *document;
@property (strong) SecurityActions *actions;

@property (assign) BOOL loading;

@end

@implementation SecurityViewController

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
                       document:(Document *)document
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    
    if (self) {
        self.moduleTitle = @"Security";
        self.moduleKey = @"security";
        self.status = 0;
        
        self.loading = NO;
        self.document = document;
        self.actions = [[SecurityActions alloc] init];
        
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(performConfigurationApplication:)
                                                     name:@"configure"
                                                   object:document];
    }
    
    return self;
}

- (void)viewDidLoad
{
    [super viewDidLoad];
}

- (BOOL)allowsConfiguration
{
    return YES;
}


- (void)performConfigurationApplication:(NSNotification *) notification
{
    SecurityViewModel *config = self.document.combinedConfiguration.security;
    [self.actions applyConfiguration:config
               withCompletionHandler: ^(NSString *response, NSError *error) {
        
    }];
}

@end
