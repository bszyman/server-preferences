//
//  ModuleViewControllerProtocol.h
//  Server Preferences
//
//  Created by Ben Szymanski on 9/12/21.
//

#ifndef ModuleViewControllerProtocol_h
#define ModuleViewControllerProtocol_h

@protocol ModuleViewController <NSObject>

- (BOOL)allowsConfiguration;
- (void)performConfigurationApplication:(NSNotification *) notification;

@end

#endif /* ModuleViewControllerProtocol_h */
