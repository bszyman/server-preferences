//
//  AddressBookViewModel.h
//  Server Preferences
//
//  Created by Ben Szymanski on 11/19/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface AddressBookViewModel : NSObject <NSCoding, NSSecureCoding>

@property (assign) BOOL serviceEnabled;

@end

NS_ASSUME_NONNULL_END
