//
//  MyAnnotation.m
//  last_day_obj_c
//
//  Created by Ahmed Nageh on 26/04/2026.
//
#import "MyAnnotation.h"

@implementation MyAnnotation

-(instancetype)initWithCoordinate:(CLLocationCoordinate2D)coord
    title:(NSString *)title
    subtitle:(NSString *)subtitle {
    
    self = [super init];
    if (self) {
        _coordinate = coord;
        _title = title;
        _subtitle = subtitle;
    }
    
    return self;
}

@end
