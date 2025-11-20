#import "AppIconProviderPlugin.h"
#if __has_include(<app_icon_provider/app_icon_provider-Swift.h>)
#import <app_icon_provider/app_icon_provider-Swift.h>
#else
#import "app_icon_provider-Swift.h"
#endif

@implementation AppIconProviderPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  [SwiftAppIconProviderPlugin registerWithRegistrar:registrar];
}
@end
