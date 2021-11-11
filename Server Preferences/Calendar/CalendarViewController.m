//
//  CalendarViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "CalendarViewController.h"
#import "Models/CalendarViewModel.h"
#import "Document.h"
#import "CombinedServerSettingsModel.h"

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

- (void)performConfigurationApplication:(NSNotification *) notification
{
    
}


@end
