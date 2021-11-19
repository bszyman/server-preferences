//
//  WebViewModel.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/5/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface WebViewModel : NSObject <NSCoding, NSSecureCoding>

@property (assign) BOOL serviceEnabled;

@property (strong) NSString *name;
@property (strong) NSString *icon;
@property (strong) NSString *largeIcon;

@property (strong) NSString *serverHomePage;
@property (assign) BOOL enableWikis;
@property (assign) BOOL enableCalendar;
@property (assign) BOOL enableBlogs;
@property (assign) BOOL enableWebmail;

@property (strong) NSMutableArray *websites;

@end

NS_ASSUME_NONNULL_END
