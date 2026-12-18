//
//  AppDelegate.h
//  MHGAdSDKDemo
//
//  Created by Jianheng Guo on 2026/7/16.
//

#import <UIKit/UIKit.h>

@interface AppDelegate : UIResponder <UIApplicationDelegate>

@property (nonatomic, weak) UIWindow *activeWindow;

/// Scene 创建完成后调用
- (void)sceneDidConnectWithWindow:(UIWindow *)window;

@end

