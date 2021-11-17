//
//  CertificateModel.h
//  Server Preferences
//
//  Created by Ben Szymanski on 11/15/21.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface CertificateModel : NSObject  <NSCoding, NSSecureCoding>

@property (copy) NSString *domainName;

- (NSDate *)expiryDate;

@end

NS_ASSUME_NONNULL_END
