//
//  DatabasesViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/11/21.
//

#import "DatabasesViewController.h"
#import "DatabasesViewModel.h"
#import "DatabasePasswordResetModel.h"
#import "DatabasesActions.h"
#import "Document.h"
#import "CombinedServerSettingsModel.h"

@interface DatabasesViewController ()

@property (strong) Document *document;
@property (strong) DatabasesActions *actions;

@property (assign) BOOL loading;

@property (weak) IBOutlet DatabasePasswordResetModel *resetPasswordObject;
@property (weak) IBOutlet NSWindow *resetPasswordWindow;
@property (weak) IBOutlet NSWindow *saveProgressWindow;

@end

@implementation DatabasesViewController

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
                       document:(Document *)document
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    
    if (self) {
        self.moduleTitle = @"Databases";
        self.moduleKey = @"databases";
        self.status = 0;
        
        self.loading = NO;
        self.document = document;
        self.actions = [[DatabasesActions alloc] init];
        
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

- (DatabasesViewModel *)databasesViewModel
{
    return self.document.combinedConfiguration.database;
}

- (BOOL)allowsConfiguration
{
    return YES;
}

#pragma mark - Actions

- (void)performConfigurationApplication:(NSNotification *) notification
{
    DatabasesViewModel *config = self.document.combinedConfiguration.database;
    [self.actions applyConfiguration:config
               withCompletionHandler: ^(NSString *response, NSError *error) {
        
    }];
}

- (IBAction)beginResettingMySqlPassword:(id)sender
{
    [self.resetPasswordObject resetForMysql];
    
    if (self.resetPasswordWindow) {
        [[[self.document documentWindow] window] beginSheet:self.resetPasswordWindow completionHandler:^(NSModalResponse responseCode) {
            if (responseCode == NSModalResponseOK) {
                [self.actions resetPasswordForMysql:^(NSString *response, NSError *error) {
                }];
            }
        }];
    }
}

- (IBAction)beginResettingPgsqlPassword:(id)sender
{
    [self.resetPasswordObject resetForPgsql];
    
    if (self.resetPasswordWindow) {
        [[[self.document documentWindow] window] beginSheet:self.resetPasswordWindow completionHandler:^(NSModalResponse responseCode) {
            if (responseCode == NSModalResponseOK) {
                [self.actions resetPasswordForPostgresql:^(NSString *response, NSError *error) {
                }];
            }
        }];
    }
}

- (IBAction)cancelResettingPassword:(id)sender
{
    [[[self.document documentWindow] window] endSheet:self.resetPasswordWindow
                                           returnCode:NSModalResponseCancel];
}

- (IBAction)completeResettingPassword:(id)sender
{
    [[[self.document documentWindow] window] endSheet:self.resetPasswordWindow
                                           returnCode:NSModalResponseOK];
}

- (void)initateRemoteConfigurationApplication
{
    if (self.saveProgressWindow) {
        [[[self.document documentWindow] window] beginSheet:self.saveProgressWindow completionHandler:^(NSModalResponse responseCode) {
            
        }];
    }
}

- (IBAction)completeRemoteConfigurationApplication:(id)sender
{
    [[[self.document documentWindow] window] endSheet:self.saveProgressWindow
                                           returnCode:NSModalResponseOK];
}

@end
