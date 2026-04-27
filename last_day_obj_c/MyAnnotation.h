//
//  MyAnnotation.h
//  last_day_obj_c
//
//  Created by Ahmed Nageh on 26/04/2026.
//

#import <Foundation/Foundation.h>
#import <MapKit/MapKit.h>


NS_ASSUME_NONNULL_BEGIN

@interface MyAnnotation : NSObject<MKAnnotation>

@property (nonatomic, assign) CLLocationCoordinate2D coordinate;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *subtitle;

-(instancetype)initWithCoordinate:(CLLocationCoordinate2D)coord
                             title:(NSString *)title
                          subtitle:(NSString *)subtitle;

@end

NS_ASSUME_NONNULL_END
