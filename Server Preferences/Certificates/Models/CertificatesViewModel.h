//
//  CertificatesViewModel.h
//  Server Preferences
//
//  Created by Ben Szymanski on 11/15/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface CertificatesViewModel : NSObject <NSCoding, NSSecureCoding>

@property (strong) NSMutableArray *certificates;

@end

NS_ASSUME_NONNULL_END
