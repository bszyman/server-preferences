//
//  LauncherViewController.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import <Cocoa/Cocoa.h>
@class Document;

NS_ASSUME_NONNULL_BEGIN

@interface LauncherViewController : NSViewController

@property (strong) Document *document;

- (IBAction)swapToWebModule:(id)sender;

@end

NS_ASSUME_NONNULL_END
