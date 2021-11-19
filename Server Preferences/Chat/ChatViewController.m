//
//  ChatViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "ChatViewController.h"
#import "Document.h"
#import "CombinedServerSettingsModel.h"
#import "ChatActions.h"
#import "ChatViewModel.h"

@interface ChatViewController ()

@property (strong) Document *document;
@property (strong) ChatActions *actions;

@end

@implementation ChatViewController

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
                       document:(Document *)document
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    
    if (self) {
        self.moduleTitle = @"Chat";
        self.moduleKey = @"chat";
        self.status = 0;
        
        self.document = document;
        self.actions = [[ChatActions alloc] init];
        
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

#pragma mark - Computed Properties

- (ChatViewModel *)chatViewModel
{
    return self.document.combinedConfiguration.chat;
}

- (CertificatesViewModel *)certificatesViewModel
{
    return self.document.combinedConfiguration.certificates;
}

- (BOOL)allowsConfiguration
{
    return YES;
}

#pragma mark - Actions

- (void)performConfigurationApplication:(NSNotification *)notification
{
    
}

@end
