//
//  CertificatesViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 11/15/21.
//

#import "CertificatesViewController.h"
#import "Models/CertificateModel.h"
#import "Models/CertificatesViewModel.h"
#import "Document.h"
#import "CombinedServerSettingsModel.h"

@interface CertificatesViewController ()

@property (weak) IBOutlet NSWindow *removeCertificateWindow;
@property (weak) IBOutlet NSWindow *editCertificateWindow;
@property (weak) IBOutlet NSWindow *addCertificateWindow;
@property (weak) IBOutlet NSArrayController *certificates;

@property (strong) Document *document;

@property (strong) CertificateModel *editing;

@end

@implementation CertificatesViewController

#pragma mark - Initialization

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
                       document:(Document *)document
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    
    if (self) {
        self.moduleTitle = @"Certificates";
        self.moduleKey = @"certificates";
        self.status = 0;
        
        self.document = document;
        //self.actions = [[ChatActions alloc] init];
        
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(performConfigurationApplication:)
                                                     name:@"configure"
                                                   object:document];
    }
    
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do view setup here.
}

#pragma mark - Computed Properties

- (CertificatesViewModel *)certificatesViewModel
{
    return self.document.combinedConfiguration.certificates;
}

- (BOOL)allowsConfiguration
{
    return NO;
}

#pragma mark - Action Methods

- (IBAction)addCertificate:(id)sender
{
    self.editing = [[CertificateModel alloc] init];
    
    NSWindow *w = [[self.document documentWindow] window];
    
    [w beginSheet:self.addCertificateWindow completionHandler:^(NSModalResponse r) {
        if (r == NSModalResponseOK) {
            [self.certificates addObject:self.editing];
            [self.document saveDocument:self];
        } else {
            self.editing = nil;
        }
    }];
}

- (IBAction)confirmAddAction:(id)sender
{
    NSWindow *w = [[self.document documentWindow] window];
    
    [w endSheet:self.addCertificateWindow
     returnCode:NSModalResponseOK];
}

- (IBAction)cancelSaveAction:(id)sender
{
    NSWindow *w = [[self.document documentWindow] window];
    
    [w endSheet:self.addCertificateWindow
     returnCode:NSModalResponseCancel];
}

- (IBAction)removeCertificate:(id)sender
{
    NSWindow *w = [[self.document documentWindow] window];
    
    [w beginSheet:self.removeCertificateWindow completionHandler:^(NSModalResponse r) {
        if (r == NSModalResponseOK) {
            NSIndexSet *indexes = [self.certificates selectionIndexes];
            [self.certificates removeSelectionIndexes:indexes];
            [self.document saveDocument:self];
        }
    }];
}

- (IBAction)confirmRemoveAction:(id)sender
{
    NSWindow *w = [[self.document documentWindow] window];
    
    [w endSheet:self.removeCertificateWindow
     returnCode:NSModalResponseOK];
}

- (IBAction)cancelRemoveAction:(id)sender
{
    NSWindow *w = [[self.document documentWindow] window];
    
    [w endSheet:self.removeCertificateWindow
     returnCode:NSModalResponseCancel];
}

- (IBAction)editCertificate:(id)sender
{
    NSUInteger selectionIndex = self.certificates.selectionIndex;
    self.editing = [self.certificates.arrangedObjects objectAtIndex:selectionIndex];
    
    NSWindow *w = [[self.document documentWindow] window];
    
    [w beginSheet:self.addCertificateWindow completionHandler:^(NSModalResponse r) {
        if (r == NSModalResponseOK) {
            [self.document saveDocument:self];
        } else {
            self.editing = nil;
        }
    }];
}

- (IBAction)confirmEditAction:(id)sender
{
    NSWindow *w = [[self.document documentWindow] window];
    
    [w endSheet:self.editCertificateWindow
     returnCode:NSModalResponseOK];
}

- (IBAction)cancelEditAction:(id)sender
{
    NSWindow *w = [[self.document documentWindow] window];
    
    [w endSheet:self.editCertificateWindow
     returnCode:NSModalResponseCancel];
}

- (void)performConfigurationApplication:(NSNotification *)notiifcation
{
    
}

@end
