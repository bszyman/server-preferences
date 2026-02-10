//
//  SPSSHClient.m
//  Server Preferences
//
//  Created by Codex on 2/9/26.
//

#import "SPSSHClient.h"
#import "SPSSHResult.h"

NSString * const SPSSHErrorDomain = @"SPSSHErrorDomain";

@interface SPSSHClient ()

@property (nonatomic, copy) NSString *host;
@property (nonatomic, copy) NSString *username;
@property (nonatomic, strong, nullable) NSNumber *port;
@property (nonatomic, copy, nullable) NSString *identityFile;
@property (nonatomic, copy, nullable) NSArray<NSString *> *additionalArguments;

@end

@implementation SPSSHClient

- (instancetype)initWithHost:(NSString *)host
                    username:(NSString *)username
                        port:(NSNumber * _Nullable)port
                identityFile:(NSString * _Nullable)identityFile
         additionalArguments:(NSArray<NSString *> * _Nullable)additionalArguments
{
    self = [super init];
    if (self) {
        _host = [host copy];
        _username = [username copy];
        _port = port;
        _identityFile = [identityFile copy];
        _additionalArguments = [additionalArguments copy];
    }
    return self;
}

- (SPSSHResult * _Nullable)executeCommand:(NSString *)command error:(NSError **)error
{
    if (command.length == 0) {
        if (error != nil) {
            *error = [NSError errorWithDomain:SPSSHErrorDomain
                                         code:1
                                     userInfo:@{NSLocalizedDescriptionKey: @"Command cannot be empty."}];
        }
        return nil;
    }

    NSTask *task = [[NSTask alloc] init];
    task.launchPath = @"/usr/bin/ssh";

    NSMutableArray<NSString *> *arguments = [[NSMutableArray alloc] init];

    if (self.port != nil) {
        [arguments addObject:@"-p"];
        [arguments addObject:[self.port stringValue]];
    }

    if (self.identityFile.length > 0) {
        [arguments addObject:@"-i"];
        [arguments addObject:self.identityFile];
    }

    [arguments addObjectsFromArray:@[@"-o", @"BatchMode=yes",
                                     @"-o", @"ConnectTimeout=10",
                                     @"-o", @"ServerAliveInterval=5",
                                     @"-o", @"ServerAliveCountMax=2",
                                     @"-o", @"StrictHostKeyChecking=accept-new",
                                     @"-o", @"LogLevel=ERROR"]];

    if (self.additionalArguments.count > 0) {
        [arguments addObjectsFromArray:self.additionalArguments];
    }

    NSString *target = [NSString stringWithFormat:@"%@@%@", self.username, self.host];
    [arguments addObject:target];
    [arguments addObject:command];

    task.arguments = arguments;

    NSPipe *stdoutPipe = [NSPipe pipe];
    NSPipe *stderrPipe = [NSPipe pipe];
    task.standardOutput = stdoutPipe;
    task.standardError = stderrPipe;

    @try {
        [task launch];
    } @catch (NSException *exception) {
        if (error != nil) {
            *error = [NSError errorWithDomain:SPSSHErrorDomain
                                         code:2
                                     userInfo:@{NSLocalizedDescriptionKey: exception.reason ?: @"Failed to launch ssh."}];
        }
        return nil;
    }

    [task waitUntilExit];

    NSData *stdoutData = [stdoutPipe.fileHandleForReading readDataToEndOfFile];
    NSData *stderrData = [stderrPipe.fileHandleForReading readDataToEndOfFile];

    NSString *stdoutString = [[NSString alloc] initWithData:stdoutData encoding:NSUTF8StringEncoding] ?: @"";
    NSString *stderrString = [[NSString alloc] initWithData:stderrData encoding:NSUTF8StringEncoding] ?: @"";

    SPSSHResult *result = [[SPSSHResult alloc] init];
    result.standardOutput = stdoutString;
    result.standardError = stderrString;
    result.exitStatus = task.terminationStatus;

    if (result.exitStatus != 0 && error != nil) {
        *error = [NSError errorWithDomain:SPSSHErrorDomain
                                     code:result.exitStatus
                                 userInfo:@{NSLocalizedDescriptionKey: @"SSH command failed.",
                                            @"stdout": stdoutString,
                                            @"stderr": stderrString}];
    }

    return result;
}

- (void)executeCommand:(NSString *)command
            completion:(void (^)(SPSSHResult * _Nullable result, NSError * _Nullable error))completion
{
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        NSError *error = nil;
        SPSSHResult *result = [self executeCommand:command error:&error];
        dispatch_async(dispatch_get_main_queue(), ^{
            completion(result, error);
        });
    });
}

@end
