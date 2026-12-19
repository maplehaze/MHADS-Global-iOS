//
//  AppDelegate.m
//  MHGAdSDKDemo
//
//  Created by Jianheng on 2025/1/13.
//

#import "AppDelegate.h"
#import <AppTrackingTransparency/AppTrackingTransparency.h>
#import <MHGAdSDK/MHGAdSDK.h>

#import "MHMainViewController.h"
#import "UIView+toast.h"
#include <objc/runtime.h>

@interface AppDelegate ()


@end

@implementation AppDelegate


- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    
    
    if (@available(iOS 13.0, *)) {
        UINavigationBarAppearance *appearance = [[UINavigationBarAppearance alloc] init];
        [appearance configureWithOpaqueBackground];
        appearance.backgroundColor = [UIColor colorWithRed:226/255.0 green:142/255.0 blue:100/255.0 alpha:1];
        [UINavigationBar appearance].standardAppearance = appearance;
        [UINavigationBar appearance].scrollEdgeAppearance = appearance;
        [UINavigationBar appearance].compactAppearance = appearance;
    } else {
        // Fallback on earlier versions
        [[UINavigationBar appearance] setBarTintColor:[UIColor redColor]];
        [[UINavigationBar appearance] setTranslucent:NO];
        [[UINavigationBar appearance] setTitleTextAttributes:@{
            NSForegroundColorAttributeName: [UIColor whiteColor]
        }];
    }

    
    [self configMHAd];

    // Execute code block after a delay
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        if (@available(iOS 14, *)) {
            // iOS 14
            [ATTrackingManager requestTrackingAuthorizationWithCompletionHandler:^(ATTrackingManagerAuthorizationStatus status) {
                if (status == ATTrackingManagerAuthorizationStatusAuthorized) {
                    [[MHGAdManager sharedManager] registerApp];
                } else {
                    [[MHGAdManager sharedManager] registerApp];
                }
            }];
        } else {
            // Fallback on earlier versions
            [[MHGAdManager sharedManager] registerApp];
        }
    });
    
    [self showMianVC];

    
    return YES;
}


- (void)configMHAd {
    [MHGAdConfiguration sharedConfig].appID = @"210038";
    [MHGAdConfiguration sharedConfig].allowShake = NO;
    [MHGAdConfiguration sharedConfig].allowLocation = YES;
}


@end
