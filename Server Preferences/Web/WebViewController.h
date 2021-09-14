//
//  WebViewController.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import <Cocoa/Cocoa.h>
#import "../ModuleViewControllerProtocol.h"
@class Document;

NS_ASSUME_NONNULL_BEGIN

@interface WebViewController : NSViewController <ModuleViewController>

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
                       document:(Document *)document;

@end

NS_ASSUME_NONNULL_END
