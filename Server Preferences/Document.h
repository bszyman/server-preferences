//
//  Document.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import <Cocoa/Cocoa.h>
@class CombinedServerSettingsModel;

@interface Document : NSDocument

@property (strong) CombinedServerSettingsModel *combinedConfiguration;

- (NSWindowController *)documentWindow;
- (void)swapToHomeView;
- (void)swapToUsersView;
- (void)swapToGroupsView;
- (void)swapToFileSharingView;
- (void)swapToAddressBookView;
- (void)swapToCalendarView;
- (void)swapToChatView;
- (void)swapToMailView;
- (void)swapToWebView;
- (void)swapToVpnView;
- (void)swapToInformationView;
- (void)swapToLogsView;
- (void)swapToSecurityView;
- (void)swapToDatabaseView;

- (IBAction)applyConfigurationForCurrentModule:(id)sender;

@end
