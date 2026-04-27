//
//  ViewController.m
//  last_day_obj_c
//
//  Created by Ahmed Nageh on 26/04/2026.
//

#import "ViewController.h"
#import "MyAnnotation.h"
#import <MapKit/MapKit.h>

@interface ViewController ()
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self.myMap setDelegate:self];
    
    self.locationManager = [[CLLocationManager alloc] init];
    self.locationManager.delegate = self;
    [self.locationManager requestWhenInUseAuthorization];
        
    self.myMap.showsUserLocation = YES;
    
}

- (void)mapView:(MKMapView *)mapView regionWillChangeAnimated:(BOOL)animated{
    NSLog(@"regionWillChangeAnimated");
}

- (void)mapView:(MKMapView *)mapView regionDidChangeAnimated:(BOOL)animated{
    NSLog(@"regionDidChangeAnimated");
    
}
- (IBAction)addAnnotation:(id)sender {
    
        CGPoint touchedPoint = [sender locationInView:_myMap];
        
        // (Latitude & Longitude)
        CLLocationCoordinate2D touchedLocation = [_myMap convertPoint:touchedPoint toCoordinateFromView:_myMap];
    
        if (self.myAnnotation != nil) {
            [_myMap removeAnnotation:self.myAnnotation];
        }
        
        MyAnnotation *annotation = [MyAnnotation new];
        annotation.coordinate = touchedLocation;
        annotation.title = @"custom Annotation";
        annotation.subtitle = @"Details";
        
       self.myAnnotation = annotation;
        [_myMap addAnnotation:annotation];
}


-(void)locationManagerDidChangeAuthorization:(CLLocationManager *)manager {
    CLAuthorizationStatus status = manager.authorizationStatus;
    if (status == kCLAuthorizationStatusAuthorizedWhenInUse || status == kCLAuthorizationStatusAuthorizedAlways) {
        [self.locationManager startUpdatingLocation];
    }
}

- (void)locationManager:(CLLocationManager *)manager didUpdateLocations:(NSArray<CLLocation *> *)locations {
    // 1. الحصول على آخر موقع تم تحديده
    CLLocation *location = [locations lastObject];
    
    // 2. تحديد مستوى الزووم (المنطقة اللي عايز تظهرها)
    MKCoordinateSpan span = MKCoordinateSpanMake(0.01, 0.01);
    MKCoordinateRegion region = MKCoordinateRegionMake(location.coordinate, span);
    
    // 3. تحريك الخريطة للمكان ده
    [self.myMap setRegion:region animated:YES];
    
    // 4. وقف التحديث عشان نوفر البطارية وما يفضلش "يشد" الخريطة لمكانك كل ما تتحرك
    [self.locationManager stopUpdatingLocation];
}


- (MKAnnotationView *)mapView:(MKMapView *)mapView viewForAnnotation:(id<MKAnnotation>)annotation {
    if ([annotation isKindOfClass:[MKUserLocation class]]) return nil;

    static NSString *identifier = @"CustomPin";
    MKAnnotationView *annotationView = [mapView dequeueReusableAnnotationViewWithIdentifier:identifier];

    if (annotationView == nil) {
        annotationView = [[MKAnnotationView alloc] initWithAnnotation:annotation reuseIdentifier:identifier];
        annotationView.canShowCallout = YES;
    } else {
        annotationView.annotation = annotation;
    }

    // 1. هات الصورة الأصلية من الـ Assets
    UIImage *img = [UIImage imageNamed:@"car"];

    // 2. حدد الـ Height والـ Width اللي إنت عايزهم هنا فوراً
    float customWidth = 40.0;
    float customHeight = 40.0;

    // 3. كود التصغير "في مكانه" (Inline)
    UIGraphicsBeginImageContext(CGSizeMake(customWidth, customHeight));
    [img drawInRect:CGRectMake(0, 0, customWidth, customHeight)];
    UIImage *scaledImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();

    // 4. حط الصورة المصغرة في الـ View
    annotationView.image = scaledImage;

    return annotationView;
}


@end
