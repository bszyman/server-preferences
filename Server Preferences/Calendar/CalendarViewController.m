//
//  CalendarViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "CalendarViewController.h"
#import "Document.h"
#import "CombinedServerSettingsModel.h"
#import "Models/CalendarViewModel.h"

@interface CalendarViewController ()

@property (strong) Document *document;
@property (assign) BOOL loading;

@end

@implementation CalendarViewController

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
                       document:(Document *)document
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    
    if (self) {
        self.moduleTitle = @"Calendar";
        self.moduleKey = @"calendar";
        self.status = 0;
        
        self.loading = NO;
        self.document = document;
        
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

- (CalendarViewModel *)calendarViewModel
{
    return self.document.combinedConfiguration.calendar;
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

- (void)performConfigurationApplication:(NSNotification *) notification
{
    
}


@end
