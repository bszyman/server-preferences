//
//  CertificatesViewController.h
//  Server Preferences
//
//  Created by Ben Szymanski on 11/15/21.
//

#import <Cocoa/Cocoa.h>
@class Document;

NS_ASSUME_NONNULL_BEGIN

@interface CertificatesViewController : NSViewController

@property (copy) NSString *moduleTitle;
@property (copy) NSString *moduleKey;
@property (assign) NSUInteger status;

- (instancetype)initWithNibName:(NSNibName)nibNameOrNil
                         bundle:(NSBundle *)nibBundleOrNil
                       document:(Document *)document;

@end

NS_ASSUME_NONNULL_END
