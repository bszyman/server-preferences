//
//  FileSharingViewController.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import <Cocoa/Cocoa.h>

NS_ASSUME_NONNULL_BEGIN

@interface FileSharingViewController : NSViewController

@property (copy) NSString *moduleTitle;
@property (copy) NSString *moduleKey;
@property (assign) NSUInteger status;

@end

NS_ASSUME_NONNULL_END
