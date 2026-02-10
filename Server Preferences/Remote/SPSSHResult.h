//
//  SPSSHResult.h
//  Server Preferences
//
//  Created by Codex on 2/9/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SPSSHResult : NSObject

@property (nonatomic, copy) NSString *standardOutput;
@property (nonatomic, copy) NSString *standardError;
@property (nonatomic, assign) int exitStatus;

@end

NS_ASSUME_NONNULL_END
