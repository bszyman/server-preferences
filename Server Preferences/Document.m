//
//  Document.m
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import "Document.h"
#import "CombinedServerSettingsModel.h"
#import "AddressBook/AddressBookViewController.h"
#import "Calendar/CalendarViewController.h"
#import "Chat/ChatViewController.h"
#import "FileSharing/FileSharingViewController.h"
#import "Groups/GroupsViewController.h"
#import "Information/InformationViewController.h"
#import "Launcher/LauncherViewController.h"
#import "Logs/LogsViewController.h"
#import "Mail/MailViewController.h"
#import "Security/SecurityViewController.h"
#import "Users/UsersViewController.h"
#import "Vpn/VpnViewController.h"
#import "Web/WebViewController.h"
#import "Databases/DatabasesViewController.h"
#import "ServiceListGroupItem.h"
#import "Certificates/CertificatesViewController.h"

@interface Document ()

@property (strong) NSViewController *activeViewController;

@property (strong) AddressBookViewController *addressBookViewController;
@property (strong) CalendarViewController *calendarViewController;
@property (strong) ChatViewController *chatViewController;
@property (strong) FileSharingViewController *fileSharingViewController;
@property (strong) GroupsViewController *groupsViewController;
@property (strong) InformationViewController *informationViewController;
@property (strong) LauncherViewController *launcherViewController;
@property (strong) LogsViewController *logsViewController;
@property (strong) MailViewController *mailViewController;
@property (strong) SecurityViewController *securityViewController;
@property (strong) UsersViewController *usersViewController;
@property (strong) VpnViewController *vpnViewController;
@property (strong) WebViewController *webViewController;
@property (strong) DatabasesViewController *databaseViewController;
@property (strong) CertificatesViewController *certificatesViewController;

@property (copy) NSArray *serviceList;

@property (weak) IBOutlet NSView *contentView;
@property (weak) IBOutlet NSOutlineView *sourceList;

@property (assign) BOOL loading;
@property (copy) NSString *loadingMessage;

@end

@implementation Document

+ (BOOL)autosavesInPlace
{
    return YES;
}

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.serviceList = @[];
        
        self.loading = NO;
        self.loadingMessage = @"Reading Configuration...";
        
        // Accounts
        self.usersViewController = [[UsersViewController alloc] initWithNibName:@"UsersViewController"
                                                                         bundle:NSBundle.mainBundle];

        self.groupsViewController = [[GroupsViewController alloc] initWithNibName:@"GroupsViewController"
                                                                           bundle:NSBundle.mainBundle];

        ServiceListGroupItem *accountsItem = [[ServiceListGroupItem alloc] init];
        accountsItem.moduleTitle = @"Accounts";
        accountsItem.moduleKey = @"accounts";

        NSTreeNode *accountsNode = [NSTreeNode treeNodeWithRepresentedObject:accountsItem];
        NSTreeNode *usersNode = [NSTreeNode treeNodeWithRepresentedObject:self.usersViewController];
        NSTreeNode *groupsNode = [NSTreeNode treeNodeWithRepresentedObject:self.groupsViewController];
        
        [accountsNode.mutableChildNodes addObjectsFromArray:@[
            usersNode,
            groupsNode
        ]];

        // Status
        self.logsViewController = [[LogsViewController alloc] initWithNibName:@"LogsViewController"
                                                                       bundle:NSBundle.mainBundle];

        ServiceListGroupItem *statusItem = [[ServiceListGroupItem alloc] init];
        statusItem.moduleTitle = @"Status";
        statusItem.moduleKey = @"status";

        NSTreeNode *statusNode = [NSTreeNode treeNodeWithRepresentedObject:statusItem];
        NSTreeNode *logsNode = [NSTreeNode treeNodeWithRepresentedObject:self.logsViewController];
        
        [statusNode.mutableChildNodes addObjectsFromArray:@[
            logsNode
        ]];

        // Services
        self.addressBookViewController = [[AddressBookViewController alloc]
                                          initWithNibName:@"AddressBookViewController"
                                          bundle:NSBundle.mainBundle
                                          document:self];

        self.calendarViewController = [[CalendarViewController alloc]
                                       initWithNibName:@"CalendarViewController"
                                       bundle:NSBundle.mainBundle
                                       document:self];

        self.chatViewController = [[ChatViewController alloc]
                                   initWithNibName:@"ChatViewController"
                                   bundle:NSBundle.mainBundle
                                   document:self];

        self.fileSharingViewController = [[FileSharingViewController alloc]
                                          initWithNibName:@"FileSharingViewController"
                                          bundle:NSBundle.mainBundle];

        self.mailViewController = [[MailViewController alloc]
                                   initWithNibName:@"MailViewController"
                                   bundle:NSBundle.mainBundle];

        self.webViewController = [[WebViewController alloc]
                                  initWithNibName:@"WebViewController"
                                  bundle:NSBundle.mainBundle
                                  document:self];

        self.vpnViewController = [[VpnViewController alloc]
                                  initWithNibName:@"VpnViewController"
                                  bundle:NSBundle.mainBundle];

        self.securityViewController = [[SecurityViewController alloc]
                                       initWithNibName:@"SecurityViewController"
                                       bundle:NSBundle.mainBundle
                                       document:self];

        self.databaseViewController = [[DatabasesViewController alloc]
                                       initWithNibName:@"DatabasesViewController"
                                       bundle:NSBundle.mainBundle
                                       document:self];

        ServiceListGroupItem *servicesItem = [[ServiceListGroupItem alloc] init];
        servicesItem.moduleTitle = @"Services";
        servicesItem.moduleKey = @"services";

        NSTreeNode *servicesNode = [NSTreeNode treeNodeWithRepresentedObject:servicesItem];
        NSTreeNode *addressBookNode = [NSTreeNode treeNodeWithRepresentedObject:self.addressBookViewController];
        NSTreeNode *calendarNode = [NSTreeNode treeNodeWithRepresentedObject:self.calendarViewController];
        NSTreeNode *chatNode = [NSTreeNode treeNodeWithRepresentedObject:self.chatViewController];
        NSTreeNode *fileSharingNode = [NSTreeNode treeNodeWithRepresentedObject:self.fileSharingViewController];
        NSTreeNode *mailNode = [NSTreeNode treeNodeWithRepresentedObject:self.mailViewController];
        NSTreeNode *webNode = [NSTreeNode treeNodeWithRepresentedObject:self.webViewController];
        NSTreeNode *vpnNode = [NSTreeNode treeNodeWithRepresentedObject:self.vpnViewController];
        NSTreeNode *securityNode = [NSTreeNode treeNodeWithRepresentedObject:self.securityViewController];
        NSTreeNode *databaseNode = [NSTreeNode treeNodeWithRepresentedObject:self.databaseViewController];
        
        [servicesNode.mutableChildNodes addObjectsFromArray:@[
            addressBookNode,
            calendarNode,
            chatNode,
            fileSharingNode,
            mailNode,
            webNode,
            vpnNode,
            securityNode,
            databaseNode
        ]];

        // Information
        self.informationViewController = [[InformationViewController alloc] initWithNibName:@"InformationViewController"
                                                                                     bundle:NSBundle.mainBundle
                                                                                   document:self];
        
        self.certificatesViewController = [[CertificatesViewController alloc] initWithNibName:@"CertificatesViewController" bundle:NSBundle.mainBundle document:self];
        
        ServiceListGroupItem *serverItem = [[ServiceListGroupItem alloc] init];
        serverItem.moduleTitle = @"Server";
        serverItem.moduleKey = @"server";
        
        NSTreeNode *serverNode = [NSTreeNode treeNodeWithRepresentedObject:serverItem];
        NSTreeNode *computerInfoNode = [NSTreeNode treeNodeWithRepresentedObject:self.informationViewController];
        NSTreeNode *certificatesNode = [NSTreeNode treeNodeWithRepresentedObject:self.certificatesViewController];
        
        [serverNode.mutableChildNodes addObjectsFromArray:@[
            computerInfoNode,
            certificatesNode
        ]];

        NSArray *topLevelNodes = @[
            serverNode,
            statusNode,
            accountsNode,
            servicesNode
        ];
        
        self.serviceList = topLevelNodes;
        
        for (NSTreeNode *node in topLevelNodes) {
            [self.sourceList expandItem:node];
        }
        
        // Add your subclass-specific initialization here.
        self.combinedConfiguration = [[CombinedServerSettingsModel alloc] init];
        //[self swapToHomeView];
        
        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(changedSidebarNavigation:) name:@"changedSidebarNavigation" object:nil];
    }
    
    return self;
}

- (NSString *)windowNibName
{
    // Override returning the nib file name of the document
    // If you need to use a subclass of NSWindowController or if your document supports multiple NSWindowControllers, you should remove this method and override -makeWindowControllers instead.
    return @"Document";
}


- (NSData *)dataOfType:(NSString *)typeName error:(NSError **)outError
{
    // Insert code here to write your document to data of the specified type. If outError != NULL, ensure that you create and set an appropriate error if you return nil.
    // Alternatively, you could remove this method and override -fileWrapperOfType:error:, -writeToURL:ofType:error:, or -writeToURL:ofType:forSaveOperation:originalContentsURL:error: instead.
//    [NSException raise:@"UnimplementedMethod" format:@"%@ is unimplemented", NSStringFromSelector(_cmd)];
//    return nil;
    
    NSError *archiverError = nil;
    NSData *archiveData = [NSKeyedArchiver archivedDataWithRootObject:self.combinedConfiguration
                                                requiringSecureCoding:YES
                                                                error:&archiverError];
    
    if (archiverError != nil) {
        NSLog(@"%@", archiverError);
    }
    
    return archiveData;
}


- (BOOL)readFromData:(NSData *)data ofType:(NSString *)typeName error:(NSError **)outError
{
    // Insert code here to read your document from the given data of the specified type. If outError != NULL, ensure that you create and set an appropriate error if you return NO.
    // Alternatively, you could remove this method and override -readFromFileWrapper:ofType:error: or -readFromURL:ofType:error: instead.
    // If you do, you should also override -isEntireFileLoaded to return NO if the contents are lazily loaded.
//    [NSException raise:@"UnimplementedMethod" format:@"%@ is unimplemented", NSStringFromSelector(_cmd)];
//    return YES;
        
    NSError *unarchiverError = nil;
    CombinedServerSettingsModel *combinedConfiguration = [NSKeyedUnarchiver unarchivedObjectOfClass:[CombinedServerSettingsModel class]
                                                         fromData:data
                                                            error:&unarchiverError];
    
    if (unarchiverError != nil) {
        NSLog(@"%@", unarchiverError);
        return NO;
    }
    
    self.combinedConfiguration = combinedConfiguration;
    return YES;
}

- (void)windowControllerDidLoadNib:(NSWindowController *)windowController
{
    //[self swapToHomeView];
    
    return [super windowControllerDidLoadNib:windowController];
}

# pragma mark - Utils

- (NSWindowController *)documentWindow
{
    // https://stackoverflow.com/a/8782349/5096725
    
    if (self.windowControllers.count == 1) {
        return [self.windowControllers firstObject];
    }
    
    return nil;
}

- (void)clearAllSubviews
{
    NSWindowController *mainDocWindowController = [self documentWindow];
    
    if (mainDocWindowController != nil) {
        NSArray *subviews = self.contentView.subviews;
        for (NSView *subview in subviews) {
            [subview removeFromSuperview];
        }
    }
}

- (CGFloat)toolbarHeightForWindow: (NSWindow *)window
{
    NSToolbar *toolbar = window.toolbar;
    CGFloat toolbarHeight = 0.0;
    
    if (toolbar.visible) {
        NSRect windowFrame = [NSWindow contentRectForFrameRect:window.frame
                                                     styleMask:window.styleMask];
        
        toolbarHeight = NSHeight(windowFrame) - NSHeight(window.contentView.frame);
    }
    
    return toolbarHeight;
}

- (void)resizeMainWindowToFrame: (NSRect)newFrame
{
    NSWindowController *mainDocWindowController = [self documentWindow];
    NSView *activeSubview = [mainDocWindowController.window.contentView.subviews firstObject];
    CGSize currentSize = (activeSubview != nil) ? activeSubview.frame.size : mainDocWindowController.window.frame.size;
    
    CGFloat toolbarHeight = [self toolbarHeightForWindow:mainDocWindowController.window];
    
    CGFloat deltaWidth = newFrame.size.width - currentSize.width;
    CGFloat deltaHeight = newFrame.size.height + (toolbarHeight * 2.0) - currentSize.height;
    
    NSRect windowFrame = mainDocWindowController.window.frame;
    windowFrame.size.height += deltaHeight;
    windowFrame.origin.y -= deltaHeight;
    windowFrame.size.width += deltaWidth;
    
    [mainDocWindowController.window
     setFrame:windowFrame
     display:YES
     animate:YES];
}

- (void)setLayoutConstraintsForContentPanel:(NSView *)view
{
    NSArray *horizontalConstraint = [NSLayoutConstraint constraintsWithVisualFormat:@"H:|[contentView]|"
                                                                                       options:NSLayoutFormatAlignAllLeft
                                                                                       metrics:nil
                                                                                         views:@{
        @"contentView": view
    }];

    NSArray *verticalConstraint = [NSLayoutConstraint constraintsWithVisualFormat:@"V:|[contentView]|"
                                                                                       options:NSLayoutFormatAlignAllLeft
                                                                                       metrics:nil
                                                                                         views:@{
        @"contentView": view
    }];

    NSArray *constraints = [[NSArray alloc] initWithArray:horizontalConstraint];
    constraints = [constraints arrayByAddingObjectsFromArray:verticalConstraint];

    [NSLayoutConstraint activateConstraints:constraints];
}

# pragma mark - Navigation

- (void)changedSidebarNavigation:(NSNotification *)notification
{
    NSString *moduleKey = [notification.userInfo objectForKey:@"key"];
    
    if ([moduleKey isEqualToString:@"users"]) {
        [self swapToUsersView];
    } else if ([moduleKey isEqualToString:@"groups"]) {
        [self swapToGroupsView];
    } else if ([moduleKey isEqualToString:@"file-sharing"]) {
        [self swapToFileSharingView];
    } else if ([moduleKey isEqualToString:@"address-book"]) {
        [self swapToAddressBookView];
    } else if ([moduleKey isEqualToString:@"calendar"]) {
        [self swapToCalendarView];
    } else if ([moduleKey isEqualToString:@"chat"]) {
        [self swapToChatView];
    } else if ([moduleKey isEqualToString:@"mail"]) {
        [self swapToMailView];
    } else if ([moduleKey isEqualToString:@"web"]) {
        [self swapToWebView];
    } else if ([moduleKey isEqualToString:@"vpn"]) {
        [self swapToVpnView];
    } else if ([moduleKey isEqualToString:@"information"]) {
        [self swapToInformationView];
    } else if ([moduleKey isEqualToString:@"logs"]) {
        [self swapToLogsView];
    } else if ([moduleKey isEqualToString:@"security"]) {
        [self swapToSecurityView];
    } else if ([moduleKey isEqualToString:@"databases"]) {
        [self swapToDatabaseView];
    } else if ([moduleKey isEqualToString:@"certificates"]) {
        [self swapToCertificatesView];
    }
}

- (IBAction)navigateToHome:(NSToolbarItem *)sender
{
    [self swapToHomeView];
}

- (void)swapToHomeView
{
    if (self.launcherViewController == nil) {
        self.launcherViewController = [[LauncherViewController alloc] initWithNibName:@"LauncherViewController" bundle:NSBundle.mainBundle];
        self.launcherViewController.document = self;
    }
    
    [self setActiveViewController: self.launcherViewController];
    
    [self clearAllSubviews];
    [self resizeMainWindowToFrame:self.launcherViewController.view.frame];
    [[[[self documentWindow] window] contentView] addSubview:self.launcherViewController.view];
}

- (void)swapToUsersView
{
    if (self.usersViewController == nil) {
        UsersViewController *vc = [[UsersViewController alloc] initWithNibName:@"UsersViewController"
                                                                        bundle:NSBundle.mainBundle];
        [self setUsersViewController:vc];
    }
    
    [self setActiveViewController:self.usersViewController];
    
    [self clearAllSubviews];
    [self.contentView addSubview:self.usersViewController.view];
    
    [self setLayoutConstraintsForContentPanel:self.usersViewController.view];
}

- (void)swapToGroupsView
{
    if (self.groupsViewController == nil) {
        GroupsViewController *vc = [[GroupsViewController alloc] initWithNibName:@"GroupsViewController" bundle:NSBundle.mainBundle];
        
        [self setGroupsViewController:vc];
    }
    
    [self setActiveViewController:self.groupsViewController];
    
    [self clearAllSubviews];
    [self.contentView addSubview:self.groupsViewController.view];
    
    [self setLayoutConstraintsForContentPanel:self.groupsViewController.view];
}

- (void)swapToFileSharingView
{
    if (self.fileSharingViewController == nil) {
        FileSharingViewController *vc = [[FileSharingViewController alloc] initWithNibName:@"FileSharingViewController" bundle:NSBundle.mainBundle];
        
        [self setFileSharingViewController:vc];
    }
    
    [self setActiveViewController:self.fileSharingViewController];
    
    [self clearAllSubviews];
    [self.contentView addSubview:self.fileSharingViewController.view];
    
    [self setLayoutConstraintsForContentPanel:self.fileSharingViewController.view];
}

- (void)swapToAddressBookView
{
    if (self.addressBookViewController == nil) {
        AddressBookViewController *vc = [[AddressBookViewController alloc]
                                         initWithNibName:@"AddressBookViewController"
                                         bundle:NSBundle.mainBundle
                                         document:self
        ];
        
        [self setAddressBookViewController:vc];
    }
    
    [self setActiveViewController:self.addressBookViewController];
    
    [self clearAllSubviews];
    [self.contentView addSubview:self.addressBookViewController.view];
    
    [self setLayoutConstraintsForContentPanel:self.addressBookViewController.view];
}

- (void)swapToCalendarView
{
    if (self.calendarViewController == nil) {
        CalendarViewController *vc = [[CalendarViewController alloc] initWithNibName:@"CalendarViewController" bundle:NSBundle.mainBundle document:self];
        
        [self setCalendarViewController:vc];
    }
    
    [self setActiveViewController:self.calendarViewController];
    
    [self clearAllSubviews];
    [self.contentView addSubview:self.calendarViewController.view];
    
    [self setLayoutConstraintsForContentPanel:self.calendarViewController.view];
}

- (void)swapToChatView
{
    if (self.chatViewController == nil) {
        ChatViewController *vc = [[ChatViewController alloc] initWithNibName:@"ChatViewController" bundle:NSBundle.mainBundle document:self];
        
        [self setChatViewController:vc];
    }
    
    [self setActiveViewController:self.chatViewController];
    
    [self clearAllSubviews];
    [self.contentView addSubview:self.chatViewController.view];
    
    [self setLayoutConstraintsForContentPanel:self.chatViewController.view];
}

- (void)swapToMailView
{
    if (self.mailViewController == nil) {
        MailViewController *vc = [[MailViewController alloc] initWithNibName:@"MailViewController" bundle:NSBundle.mainBundle];
        
        [self setMailViewController:vc];
    }
    
    [self setActiveViewController:self.mailViewController];
    
    [self clearAllSubviews];
    [self.contentView addSubview:self.mailViewController.view];
    
    [self setLayoutConstraintsForContentPanel:self.mailViewController.view];
}

- (void)swapToWebView
{
    if (self.webViewController == nil) {
        WebViewController *vc = [[WebViewController alloc] initWithNibName:@"WebViewController"
                                                                    bundle:NSBundle.mainBundle
                                                                  document:self];
        
        [self setWebViewController:vc];
    }
    
    [self setActiveViewController:self.webViewController];
    
    [self clearAllSubviews];
    [self.contentView addSubview:self.webViewController.view];
    
    [self setLayoutConstraintsForContentPanel:self.webViewController.view];
}

- (void)swapToVpnView
{
    if (self.vpnViewController == nil) {
        VpnViewController *vc = [[VpnViewController alloc] initWithNibName:@"VpnViewController" bundle:NSBundle.mainBundle];
        
        [self setVpnViewController:vc];
    }
    
    [self setActiveViewController:self.vpnViewController];
    
    [self clearAllSubviews];
    [self.contentView addSubview:self.vpnViewController.view];
    
    [self setLayoutConstraintsForContentPanel:self.vpnViewController.view];
}

- (void)swapToInformationView
{
    if (self.informationViewController == nil) {
        InformationViewController *vc = [[InformationViewController alloc] initWithNibName:@"InformationViewController" bundle:NSBundle.mainBundle document:self];
        
        [self setInformationViewController:vc];
    }
    
    [self setActiveViewController:self.informationViewController];
    
    [self clearAllSubviews];
    [self.contentView addSubview:self.informationViewController.view];
    
    [self setLayoutConstraintsForContentPanel:self.informationViewController.view];
}

- (void)swapToLogsView
{
    if (self.logsViewController == nil) {
        LogsViewController *vc = [[LogsViewController alloc] initWithNibName:@"LogsViewController" bundle:NSBundle.mainBundle];
        
        [self setLogsViewController:vc];
    }
    
    [self setActiveViewController:self.logsViewController];
    
    [self clearAllSubviews];
    [self.contentView addSubview:self.logsViewController.view];
    
    [self setLayoutConstraintsForContentPanel:self.logsViewController.view];
}

- (void)swapToSecurityView
{
    if (self.securityViewController == nil) {
        SecurityViewController *vc = [[SecurityViewController alloc] initWithNibName:@"SecurityViewController" bundle:NSBundle.mainBundle document:self];
        
        [self setSecurityViewController:vc];
    }
    
    [self setActiveViewController:self.securityViewController];
    
    [self clearAllSubviews];
    [self.contentView addSubview:self.securityViewController.view];
    
    [self setLayoutConstraintsForContentPanel:self.securityViewController.view];
}

- (void)swapToDatabaseView
{
    if (self.databaseViewController == nil) {
        DatabasesViewController *vc = [[DatabasesViewController alloc] initWithNibName:@"DatabasesViewController"
                                                                               bundle:NSBundle.mainBundle
                                                                             document:self];
        
        [self setDatabaseViewController:vc];
    }
    
    [self setActiveViewController:self.databaseViewController];
    
    [self clearAllSubviews];
    [self.contentView addSubview:self.databaseViewController.view];
    
    [self setLayoutConstraintsForContentPanel:self.databaseViewController.view];
}

- (void)swapToCertificatesView
{
    if (self.certificatesViewController == nil) {
        CertificatesViewController *vc = [[CertificatesViewController alloc] initWithNibName:@"CertificatesViewController"
                                                                                      bundle:NSBundle.mainBundle
                                                                                    document:self];
        
        [self setCertificatesViewController:vc];
    }
    
    [self setActiveViewController:self.certificatesViewController];
    
    [self clearAllSubviews];
    [self.contentView addSubview:self.certificatesViewController.view];
    
    [self setLayoutConstraintsForContentPanel:self.certificatesViewController.view];
}

#pragma mark - Actions

- (IBAction)applyConfigurationForCurrentModule:(id)sender
{
    [[NSNotificationCenter defaultCenter] postNotificationName:@"configure"
                                                        object:self.activeViewController];
}

@end
