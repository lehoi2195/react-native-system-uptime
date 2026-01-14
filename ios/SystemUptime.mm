#import "SystemUptime.h"
#import <stdint.h>
#import <sys/sysctl.h>
#import <sys/time.h>

@implementation SystemUptime

static int64_t systemUptimeMicros()
{
    struct timeval boottime;
    size_t size = sizeof(boottime);
    int mib[2] = {CTL_KERN, KERN_BOOTTIME};

    int rc = sysctl(mib, 2, &boottime, &size, NULL, 0);
    if (rc != 0) {
        return -1;
    }

    struct timeval now;
    gettimeofday(&now, NULL);

    const int64_t microsPerSec = 1000000;
    int64_t bootUs = (int64_t)boottime.tv_sec * microsPerSec + (int64_t)boottime.tv_usec;
    int64_t nowUs = (int64_t)now.tv_sec * microsPerSec + (int64_t)now.tv_usec;

    return nowUs - bootUs;
}

- (NSNumber *)getUptimeMs
{
    int64_t micros = systemUptimeMicros();
    if (micros < 0) {
        return @(-1);
    }
    return @(((double)micros) / 1000.0);
}

- (NSNumber *)getUptimeUs
{
    int64_t micros = systemUptimeMicros();
    if (micros < 0) {
        return @(-1);
    }
    return @((double)micros);
}

- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params
{
    return std::make_shared<facebook::react::NativeSystemUptimeSpecJSI>(params);
}

+ (NSString *)moduleName
{
  return @"SystemUptime";
}

@end
