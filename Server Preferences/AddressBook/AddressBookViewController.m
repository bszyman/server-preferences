//
//  AddressBookViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "AddressBookViewController.h"
#import "Document.h"
#import "CombinedServerSettingsModel.h"
#import "AddressBookActions.h"
#import "Models/AddressBookViewModel.h"

@interface AddressBookViewController ()

@property (strong) Document *document;
@property (strong) AddressBookActions *actions;

@end

@implementation AddressBookViewController

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
                       document:(Document *)document
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    
    if (self) {
        self.moduleTitle = @"Address Book";
        self.moduleKey = @"address-book";
        self.status = 0;
        
        self.document = document;
        self.actions = [[AddressBookActions alloc] init];
        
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

- (AddressBookViewModel *)addressBookViewModel
{
    return self.document.combinedConfiguration.addressBook;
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
