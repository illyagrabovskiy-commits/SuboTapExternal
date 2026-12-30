#import <UIKit/UIKit.h>
#import <AVFoundation/AVFoundation.h>

@interface HUDMainApplication : UIApplication
@end

@interface HUDAppDelegate : UIResponder <UIApplicationDelegate>
@property (strong, nonatomic) UIWindow *window;
@end

@implementation HUDMainApplication
@end

@implementation HUDAppDelegate

- (BOOL)application:(UIApplication *)app didFinishLaunchingWithOptions:(NSDictionary *)opts {
    self.window = [[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];
    self.window.windowLevel = UIWindowLevelAlert + 100;
    self.window.backgroundColor = UIColor.clearColor;
    self.window.rootViewController = [UIViewController new];
    self.window.hidden = NO;

    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    btn.frame = CGRectMake(30, 200, 55, 32);
    btn.backgroundColor = [UIColor colorWithWhite:0.08 alpha:0.55];
    btn.layer.cornerRadius = 8;
    [btn setTitle:@"ST" forState:UIControlStateNormal];
    [btn setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    btn.titleLabel.font = [UIFont boldSystemFontOfSize:14];
    [self.window.rootViewController.view addSubview:btn];

    AVAudioSession *s = AVAudioSession.sharedInstance;
    [s setCategory:AVAudioSessionCategoryPlayback error:nil];
    [s setActive:YES error:nil];

    return YES;
}

@end

int main(int argc, char *argv[]) {
    @autoreleasepool {
        return UIApplicationMain(argc, argv,
                                 NSStringFromClass(HUDMainApplication.class),
                                 NSStringFromClass(HUDAppDelegate.class));
    }
}
