//
//  InformationViewController.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import <Cocoa/Cocoa.h>
#import "../ModuleViewControllerProtocol.h"
@class Document;

NS_ASSUME_NONNULL_BEGIN

@interface InformationViewController : NSViewController <ModuleViewController>

@property (copy) NSString *moduleTitle;
@property (copy) NSString *moduleKey;
@property (assign) NSUInteger status;

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
                       document:(Document *)document;
- (void)performConfigurationApplication:(NSNotification *) notification;

- (void)serverSoftwareDescription;
- (void)processorDescription;
- (void)ramDescription;

@end

NS_ASSUME_NONNULL_END
