//
//  InformationViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "InformationViewController.h"
#import "InformationViewModel.h"
#import "InformationAlertsConfiguration.h"
#import "InformationRegistrationConfig.h"
#import "Document.h"
#import "CombinedServerSettingsModel.h"
#import "InformationActions.h"

@interface InformationViewController ()

@property (strong) Document *document;
@property (strong) InformationActions *actions;

@property (assign) BOOL loading;

@property (copy) NSString *osVersion;
@property (copy) NSString *hwModel;
@property (copy) NSString *hwArch;
@property (copy) NSString *cpuCount;
@property (strong) NSNumber *memoryAsKb;
@property (copy) NSString *hostname;
@property (copy) NSString *uptime;

@property (copy) NSString *formattedOSInformation;
@property (copy) NSString *formattedHardwareInformation;
@property (copy) NSString *formattedRamInformation;

@property (weak) IBOutlet NSWindow *configureAlertsWindow;
@property (weak) IBOutlet NSWindow *configureCertificatesWindow;
@property (weak) IBOutlet NSWindow *configureRegistrationWindow;

@property (strong) InformationAlertsConfiguration *editableAlerts;
@property (strong) InformationRegistrationConfig *editableRegistration;

@end

@implementation InformationViewController

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
                       document:(Document *)document
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    
    if (self) {
        __weak InformationViewController *weakSelf = self;
        
        self.moduleTitle = @"Information";
        self.moduleKey = @"information";
        self.status = 0;
        
        self.loading = YES;
        self.document = document;
        self.actions = [[InformationActions alloc] init];
        
        self.formattedOSInformation = @"-";
        self.formattedHardwareInformation = @"-";
        self.formattedRamInformation = @"-";
        
        self.editableAlerts = [[InformationAlertsConfiguration alloc] init];
        self.editableRegistration = [[InformationRegistrationConfig alloc] init];
        
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(performConfigurationApplication:)
                                                     name:@"configure"
                                                   object:document];
        
        [self.actions fetchSystemInformation:^(NSDictionary *response, NSError *error) {
            weakSelf.osVersion = [response objectForKey:@"osVersion"];
            weakSelf.hwModel = [response objectForKey:@"hwModel"];
            weakSelf.hwArch = [response objectForKey:@"hwArch"];
            weakSelf.cpuCount = [response objectForKey:@"cpuCount"];
            weakSelf.memoryAsKb = [response objectForKey:@"memoryAsKb"];
            weakSelf.hostname = [response objectForKey:@"hostname"];
            weakSelf.uptime = [response objectForKey:@"uptime"];
            
            weakSelf.formattedHardwareInformation = [NSString stringWithFormat:@"%@ (%@-Core)",
                                                    self.hwModel,
                                                    self.cpuCount];
            [weakSelf serverSoftwareDescription];
            [weakSelf processorDescription];
            [weakSelf ramDescription];
            
            weakSelf.loading = NO;
        }];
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

- (void)performConfigurationApplication:(NSNotification *) notification
{
//    DatabasesViewModel *config = self.document.combinedConfiguration.database;
//    [self.actions applyConfiguration:config
//               withCompletionHandler: ^(NSString *response, NSError *error) {
//
//    }];
}

# pragma mark - System Information Descriptions
- (void)serverSoftwareDescription
{
    self.formattedOSInformation = self.osVersion;
}

- (void)processorDescription
{
    self.formattedHardwareInformation = [NSString stringWithFormat:@"%@ (%@-Core)",
            self.hwModel,
            self.cpuCount];
}

- (void)ramDescription
{
    CGFloat memoryAsB = [self.memoryAsKb floatValue];
    CGFloat memoryAsKb = memoryAsB / 1024;
    CGFloat memoryAsMb = memoryAsKb / 1024;
    CGFloat memoryAsGb = memoryAsMb / 1024;
    
    self.formattedRamInformation = [NSString stringWithFormat:@"%ld GB RAM", lroundf(memoryAsGb)];
}

# pragma mark - Alerts Editing

- (IBAction)beginEditingAlerts:(id)sender
{
    NSWindow *docWindow = [[self.document documentWindow] window];
    
    InformationAlertsConfiguration *sourceConfig = self.document.combinedConfiguration.information.alertsConfig;
    
    self.editableAlerts = [[InformationAlertsConfiguration alloc] init];
    self.editableAlerts.alertsEmail = sourceConfig.alertsEmail;
    self.editableAlerts.lowDiskSpace = sourceConfig.lowDiskSpace;
    self.editableAlerts.softwareUpdatesAvailable = sourceConfig.softwareUpdatesAvailable;
    self.editableAlerts.certificateExpirationWarnings = sourceConfig.certificateExpirationWarnings;
    self.editableAlerts.virusDetectedInIncomingEmail = sourceConfig.virusDetectedInIncomingEmail;
    
    [docWindow beginSheet:self.configureAlertsWindow completionHandler:^(NSModalResponse response) {
        if (response == NSModalResponseOK) {
            self.document.combinedConfiguration.information.alertsConfig = self.editableAlerts;
        }
    }];
}

- (IBAction)cancelEditingAlerts:(id)sender
{
    NSWindow *docWindow = [[self.document documentWindow] window];
    [docWindow endSheet:self.configureAlertsWindow
             returnCode:NSModalResponseCancel];
}

- (IBAction)completeEditingAlerts:(id)sender
{
    NSWindow *docWindow = [[self.document documentWindow] window];
    [docWindow endSheet:self.configureAlertsWindow
             returnCode:NSModalResponseOK];
}

# pragma mark - Registration Editing

- (IBAction)beginEditingRegistration:(id)sender
{
    NSWindow *docWindow = [[self.document documentWindow] window];
    
    InformationRegistrationConfig *sourceConfig = self.document.combinedConfiguration.information.registrationConfig;
    
    self.editableRegistration = [[InformationRegistrationConfig alloc] init];
    
    if (sourceConfig != nil) {
        self.editableRegistration.registeredTo = sourceConfig.registeredTo;
        self.editableRegistration.organization = sourceConfig.organization;
    }
    
    [docWindow beginSheet:self.configureRegistrationWindow completionHandler:^(NSModalResponse response) {
        if (response == NSModalResponseOK) {
            self.document.combinedConfiguration.information.registrationConfig = self.editableRegistration;
        }
    }];
}

- (IBAction)cancelEditingRegistration:(id)sender
{
    NSWindow *docWindow = [[self.document documentWindow] window];
    [docWindow endSheet:self.configureRegistrationWindow
             returnCode:NSModalResponseCancel];
}

- (IBAction)completeEditingRegistration:(id)sender
{
    NSWindow *docWindow = [[self.document documentWindow] window];
    [docWindow endSheet:self.configureRegistrationWindow
             returnCode:NSModalResponseOK];
}

@end
