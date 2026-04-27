//
//  ViewController.h
//  last_day_obj_c
//
//  Created by Ahmed Nageh on 26/04/2026.
//

#import <UIKit/UIKit.h>
#import <MapKit/MapKit.h>
#import <CoreLocation/CoreLocation.h>
#import "MyAnnotation.h"

@interface ViewController : UIViewController<MKMapViewDelegate,CLLocationManagerDelegate>

@property (weak, nonatomic) IBOutlet MKMapView *myMap;
@property (strong, nonatomic) CLLocationManager *locationManager;
@property (strong, nonatomic) MyAnnotation *myAnnotation;
@end

