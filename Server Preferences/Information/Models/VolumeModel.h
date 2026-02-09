//
//  VolumeModel.h
//  Server Preferences
//
//  Created by Ben Szymanski on 11/25/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface VolumeModel : NSObject

@property (copy) NSString *fileSystem;
@property (copy) NSString *size;
@property (copy) NSString *used;
@property (copy) NSString *availble;
@property (copy) NSString *capacity;
@property (copy) NSString *mountPoint;

@end

NS_ASSUME_NONNULL_END
