//
//  DatabasesViewController.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/11/21.
//

#import <Cocoa/Cocoa.h>
#import "../ModuleViewControllerProtocol.h"
@class Document;

NS_ASSUME_NONNULL_BEGIN

@interface DatabasesViewController : NSViewController <ModuleViewController>

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
                       document:(Document *)document;
- (void)performConfigurationApplication:(NSNotification *) notification;

@end

NS_ASSUME_NONNULL_END
