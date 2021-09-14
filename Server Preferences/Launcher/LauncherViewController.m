//
//  LauncherViewController.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "LauncherViewController.h"
#import "Document.h"

@interface LauncherViewController ()

@end

@implementation LauncherViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do view setup here.
}

- (IBAction)swapToUsersModule:(id)sender
{
    [self.document swapToUsersView];
}

- (IBAction)swapToGroupsModule:(id)sender
{
    [self.document swapToGroupsView];
}

- (IBAction)swapToFileSharingModule:(id)sender
{
    [self.document swapToFileSharingView];
}

- (IBAction)swapToAddressBookModule:(id)sender
{
    [self.document swapToAddressBookView];
}

- (IBAction)swapToCalendarModule:(id)sender
{
    [self.document swapToCalendarView];
}

- (IBAction)swapToChatModule:(id)sender
{
    [self.document swapToChatView];
}

- (IBAction)swapToMailModule:(id)sender
{
    [self.document swapToMailView];
}

- (IBAction)swapToWebModule:(id)sender
{
    [self.document swapToWebView];
}

- (IBAction)swapToVpnModule:(id)sender
{
    [self.document swapToVpnView];
}

- (IBAction)swapToInformationModule:(id)sender
{
    [self.document swapToInformationView];
}

- (IBAction)swapToLogsModule:(id)sender
{
    [self.document swapToLogsView];
}

- (IBAction)swapToSecurityModule:(id)sender
{
    [self.document swapToSecurityView];
}

- (IBAction)swapToDatabaseModule:(id)sender
{
    [self.document swapToDatabaseView];
}

@end
