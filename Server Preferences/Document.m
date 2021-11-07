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

@end

@implementation Document

+ (BOOL)autosavesInPlace
{
    return YES;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        // Add your subclass-specific initialization here.
        self.combinedConfiguration = [[CombinedServerSettingsModel alloc] init];
        [self swapToHomeView];
    }
    return self;
}

- (NSString *)windowNibName {
    // Override returning the nib file name of the document
    // If you need to use a subclass of NSWindowController or if your document supports multiple NSWindowControllers, you should remove this method and override -makeWindowControllers instead.
    return @"Document";
}


- (NSData *)dataOfType:(NSString *)typeName error:(NSError **)outError {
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


- (BOOL)readFromData:(NSData *)data ofType:(NSString *)typeName error:(NSError **)outError {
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
    [self swapToHomeView];
    
    return [super windowControllerDidLoadNib:windowController];
}

# pragma MARK Utils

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
        NSArray *subviews = mainDocWindowController.window.contentView.subviews;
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

# pragma MARK Navigation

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
        self.usersViewController = [[UsersViewController alloc] initWithNibName:@"UsersViewController" bundle:NSBundle.mainBundle];
    }
    
    [self setActiveViewController: self.usersViewController];
    
    [self clearAllSubviews];
    [self resizeMainWindowToFrame:self.usersViewController.view.frame];
    [[[[self documentWindow] window] contentView] addSubview:self.usersViewController.view];
}

- (void)swapToGroupsView
{
    if (self.groupsViewController == nil) {
        self.groupsViewController = [[GroupsViewController alloc] initWithNibName:@"GroupsViewController" bundle:NSBundle.mainBundle];
    }
    
    [self setActiveViewController: self.groupsViewController];
    
    [self clearAllSubviews];
    [self resizeMainWindowToFrame:self.groupsViewController.view.frame];
    [[[[self documentWindow] window] contentView] addSubview:self.groupsViewController.view];
}

- (void)swapToFileSharingView
{
    if (self.fileSharingViewController == nil) {
        self.fileSharingViewController = [[FileSharingViewController alloc] initWithNibName:@"FileSharingViewController" bundle:NSBundle.mainBundle];
    }
    
    [self setActiveViewController: self.fileSharingViewController];
    
    [self clearAllSubviews];
    [self resizeMainWindowToFrame:self.fileSharingViewController.view.frame];
    [[[[self documentWindow] window] contentView] addSubview:self.fileSharingViewController.view];
}

- (void)swapToAddressBookView
{
    if (self.addressBookViewController == nil) {
        self.addressBookViewController = [[AddressBookViewController alloc] initWithNibName:@"AddressBookViewController" bundle:NSBundle.mainBundle];
    }
    
    [self setActiveViewController: self.addressBookViewController];
    
    [self clearAllSubviews];
    [self resizeMainWindowToFrame:self.addressBookViewController.view.frame];
    [[[[self documentWindow] window] contentView] addSubview:self.addressBookViewController.view];
}

- (void)swapToCalendarView
{
    if (self.calendarViewController == nil) {
        self.calendarViewController = [[CalendarViewController alloc] initWithNibName:@"CalendarViewController" bundle:NSBundle.mainBundle];
    }
    
    [self setActiveViewController: self.calendarViewController];
    
    [self clearAllSubviews];
    [self resizeMainWindowToFrame:self.calendarViewController.view.frame];
    [[[[self documentWindow] window] contentView] addSubview:self.calendarViewController.view];
}

- (void)swapToChatView
{
    if (self.chatViewController == nil) {
        self.chatViewController = [[ChatViewController alloc] initWithNibName:@"ChatViewController" bundle:NSBundle.mainBundle];
    }
    
    [self setActiveViewController: self.chatViewController];
    
    [self clearAllSubviews];
    [self resizeMainWindowToFrame:self.chatViewController.view.frame];
    [[[[self documentWindow] window] contentView] addSubview:self.chatViewController.view];
}

- (void)swapToMailView
{
    if (self.mailViewController == nil) {
        self.mailViewController = [[MailViewController alloc] initWithNibName:@"MailViewController" bundle:NSBundle.mainBundle];
    }
    
    [self setActiveViewController: self.mailViewController];
    
    [self clearAllSubviews];
    [self resizeMainWindowToFrame:self.mailViewController.view.frame];
    [[[[self documentWindow] window] contentView] addSubview:self.mailViewController.view];
}

- (void)swapToWebView
{
    if (self.webViewController == nil) {
        self.webViewController = [[WebViewController alloc]
                                  initWithNibName:@"WebViewController"
                                  bundle:NSBundle.mainBundle
                                  document:self];
    }
    
    [self setActiveViewController: self.webViewController];
    
    [self clearAllSubviews];
    [self resizeMainWindowToFrame:self.webViewController.view.frame];
    [[[[self documentWindow] window] contentView] addSubview:self.webViewController.view];
}

- (void)swapToVpnView
{
    if (self.vpnViewController == nil) {
        self.vpnViewController = [[VpnViewController alloc] initWithNibName:@"VpnViewController" bundle:NSBundle.mainBundle];
    }
    
    [self setActiveViewController: self.vpnViewController];
    
    [self clearAllSubviews];
    [self resizeMainWindowToFrame:self.vpnViewController.view.frame];
    [[[[self documentWindow] window] contentView] addSubview:self.vpnViewController.view];
}

- (void)swapToInformationView
{
    if (self.informationViewController == nil) {
        self.informationViewController = [[InformationViewController alloc] initWithNibName:@"InformationViewController" bundle:NSBundle.mainBundle document:self];
    }
    
    [self setActiveViewController: self.informationViewController];
    
    [self clearAllSubviews];
    [self resizeMainWindowToFrame:self.informationViewController.view.frame];
    [[[[self documentWindow] window] contentView] addSubview:self.informationViewController.view];
}

- (void)swapToLogsView
{
    if (self.logsViewController == nil) {
        self.logsViewController = [[LogsViewController alloc] initWithNibName:@"LogsViewController" bundle:NSBundle.mainBundle];
    }
    
    [self setActiveViewController: self.logsViewController];
    
    [self clearAllSubviews];
    [self resizeMainWindowToFrame:self.logsViewController.view.frame];
    [[[[self documentWindow] window] contentView] addSubview:self.logsViewController.view];
}

- (void)swapToSecurityView
{
    if (self.securityViewController == nil) {
        self.securityViewController = [[SecurityViewController alloc] initWithNibName:@"SecurityViewController" bundle:NSBundle.mainBundle];
    }
    
    [self setActiveViewController: self.securityViewController];
    
    [self clearAllSubviews];
    [self resizeMainWindowToFrame:self.securityViewController.view.frame];
    [[[[self documentWindow] window] contentView] addSubview:self.securityViewController.view];
}

- (void)swapToDatabaseView
{
    if (self.databaseViewController == nil) {
        self.databaseViewController = [[DatabasesViewController alloc] initWithNibName:@"DatabasesViewController"
                                                                                bundle:NSBundle.mainBundle
                                                                              document:self];
    }
    
    [self setActiveViewController: self.databaseViewController];
    
    [self clearAllSubviews];
    [self resizeMainWindowToFrame:self.databaseViewController.view.frame];
    [[[[self documentWindow] window] contentView] addSubview:self.databaseViewController.view];
}

- (IBAction)applyConfigurationForCurrentModule:(id)sender
{
    [[NSNotificationCenter defaultCenter] postNotificationName:@"configure"
                                                        object:self.activeViewController];
}

@end
