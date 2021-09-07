//
//  WebViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "WebViewController.h"
#import "Document.h"
#import "WebViewModel.h"
#import "WebSiteModel.h"
#import "WebActions.h"

@interface WebViewController ()

@property (strong) Document *document;
@property (strong) WebActions *actions;

@property (assign) BOOL loading;

@property (weak) IBOutlet NSWindow *addWebsiteWindow;
@property (weak) IBOutlet NSWindow *unknownIpAddressWindow;
@property (weak) IBOutlet NSWindow *addWebsiteAdvancedWindow;
@property (weak) IBOutlet NSWindow *confirmDeleteWindow;

@end

@implementation WebViewController

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
                       document:(Document *)document
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    
    if (self) {
        self.document = document;
        self.actions = [[WebActions alloc] init];
        self.loading = NO;
        
        // Enables Auto-Save Functionality
//        [self addObserver:self
//               forKeyPath:@"document.combinedConfiguraiton.web.serverHomePage"
//                  options:(NSKeyValueChangeOldKey)
//                  context:nil];
//        [self addObserver:self
//               forKeyPath:@"document.combinedConfiguraiton.web.enableWikis"
//                  options:(NSKeyValueChangeOldKey)
//                  context:nil];
//        [self addObserver:self
//               forKeyPath:@"document.combinedConfiguraiton.web.enableCalendar"
//                  options:(NSKeyValueChangeOldKey)
//                  context:nil];
//        [self addObserver:self
//               forKeyPath:@"document.combinedConfiguraiton.web.enableBlogs"
//                  options:(NSKeyValueChangeOldKey)
//                  context:nil];
//        [self addObserver:self
//               forKeyPath:@"document.combinedConfiguraiton.web.enableWebmail"
//                  options:(NSKeyValueChangeOldKey)
//                  context:nil];
    }
    
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do view setup here.
}

- (void)observeValueForKeyPath:(NSString *)keyPath
                      ofObject:(id)object
                        change:(NSDictionary<NSKeyValueChangeKey,id> *)change
                       context:(void *)context
{
    NSLog(@"should save changes...");
    //[self.actions saveConfiguration:self.configuration];
}

- (void)refreshConfiguration
{
    
}

- (IBAction)serviceStatusChanged:(NSSwitch *)sender
{
    self.loading = YES;
    __weak WebViewController *weakSelf = self;
    BOOL newServiceStatus = (sender.state == NSControlStateValueOn) ? YES : NO;
    
    [self.actions setServiceStatus:newServiceStatus
             withCompletionHandler:^(NSString *response, NSError *error) {
        weakSelf.loading = NO;
    }];
}

// Add New Website

- (IBAction)showAddWebsiteWindow:(NSButton *)sender
{
    if (self.addWebsiteWindow) {
        [[[self.document documentWindow] window] beginSheet:self.addWebsiteWindow
                                          completionHandler:^(NSModalResponse responseCode) {
            NSLog(@"complete");
        }];
    }
}

- (IBAction)cancelAddWebsite:(NSButton *)sender
{
    [[[self.document documentWindow] window] endSheet:self.addWebsiteWindow
                                           returnCode:NSModalResponseCancel];
}

- (IBAction)completeAddingWebsite:(NSButton *)sender
{
    [[[self.document documentWindow] window] endSheet:self.addWebsiteWindow
                                           returnCode:NSModalResponseOK];
}

// Manual Set Up Promt Actions

- (IBAction)addWebsiteManuallyOption:(NSButton *)sender
{
    [[[self.document documentWindow] window] endSheet:self.unknownIpAddressWindow
                                           returnCode:NSModalResponseOK];
    
    [self showWebsiteEditingWindow:sender];
}

- (IBAction)changeDomainNameOption:(NSButton *)sender
{
    [[[self.document documentWindow] window] endSheet:self.unknownIpAddressWindow
                                           returnCode:NSModalResponseOK];
    
    [self showAddWebsiteWindow:sender];
}

// Edit Website

- (IBAction)showWebsiteEditingWindow:(NSButton *)sender
{
    if (self.addWebsiteAdvancedWindow) {
        [[[self.document documentWindow] window]beginSheet:self.addWebsiteAdvancedWindow
                                         completionHandler:^(NSModalResponse responseCode) {
            NSLog(@"complete");
        }];
    }
}

- (IBAction)cancelWebsiteEditing:(NSButton *)sender
{
    [[[self.document documentWindow] window] endSheet:self.addWebsiteAdvancedWindow
                                           returnCode:NSModalResponseCancel];
}

- (IBAction)completeWebsiteEditing:(NSButton *)sender
{
    [[[self.document documentWindow] window] endSheet:self.addWebsiteAdvancedWindow
                                           returnCode:NSModalResponseOK];
}

// Delete Website

- (IBAction)showWebsiteDeletionConfirmationWindow:(NSButton *)sender
{
    if (self.confirmDeleteWindow) {
        [[[self.document documentWindow] window] beginSheet:self.confirmDeleteWindow
                                          completionHandler:^(NSModalResponse responseCode) {
            NSLog(@"complete");
        }];
    }
}

- (IBAction)cancelConfirmWebsiteDeletion:(NSButton *)sender
{
    [[[self.document documentWindow] window] endSheet:self.confirmDeleteWindow
                                           returnCode:NSModalResponseCancel];
}

- (IBAction)completeWebsiteDeletion:(NSButton *)sender
{
    [[[self.document documentWindow] window] endSheet:self.confirmDeleteWindow
                                           returnCode:NSModalResponseOK];
}

@end
