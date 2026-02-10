//
//  SPSSHClient.h
//  Server Preferences
//
//  Created by Codex on 2/9/26.
//

#import <Foundation/Foundation.h>
@class SPSSHResult;

NS_ASSUME_NONNULL_BEGIN

extern NSString * const SPSSHErrorDomain;

@interface SPSSHClient : NSObject

- (instancetype)initWithHost:(NSString *)host
                    username:(NSString *)username
                        port:(NSNumber * _Nullable)port
                identityFile:(NSString * _Nullable)identityFile
         additionalArguments:(NSArray<NSString *> * _Nullable)additionalArguments NS_DESIGNATED_INITIALIZER;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

- (SPSSHResult * _Nullable)executeCommand:(NSString *)command error:(NSError **)error;
- (void)executeCommand:(NSString *)command
            completion:(void (^)(SPSSHResult * _Nullable result, NSError * _Nullable error))completion;

@end

NS_ASSUME_NONNULL_END
