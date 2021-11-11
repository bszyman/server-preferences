//
//  ServiceListGroupItem.h
//  Server Preferences
//
//  Created by Ben Szymanski on 11/7/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface ServiceListGroupItem : NSObject

@property (copy) NSString *moduleTitle;
@property (copy) NSString *moduleKey;
@property (assign) BOOL isLeaf;

@end

NS_ASSUME_NONNULL_END
