//
//  CodaNowPlayingGuard.m
//  Coda 插件合集 · 系统 Now Playing 看门狗（v99）
//

#import <Foundation/Foundation.h>
#import <MediaPlayer/MediaPlayer.h>
#import <AVFoundation/AVFoundation.h>
#import <UIKit/UIKit.h>
#import <objc/runtime.h>

static NSDictionary *gCodaGoodNowPlaying = nil;
static NSTimeInterval gCodaGoodNowPlayingTime = 0;
static double gCodaLastPlaybackRate = 0;
static BOOL gCodaGuardInstalled = NO;
static BOOL gCodaGuardRepublishing = NO;
static dispatch_source_t gCodaGuardTimer = NULL;

static BOOL CodaGuardOtherAudioPlaying(void) {
    @try {
        return AVAudioSession.sharedInstance.isOtherAudioPlaying;
    } @catch (__unused NSException *e) {
        return NO;
    }
}

static BOOL CodaGuardIsEmptyInfo(NSDictionary *info) {
    if (![info isKindOfClass:[NSDictionary class]] || info.count == 0) return YES;
    id title = info[MPMediaItemPropertyTitle];
    if (![title isKindOfClass:[NSString class]] || [(NSString *)title length] == 0) return YES;
    return NO;
}

static void CodaGuardEnableRemoteCommands(void) {
    @try {
        MPRemoteCommandCenter *rc = [MPRemoteCommandCenter sharedCommandCenter];
        rc.playCommand.enabled = YES;
        rc.pauseCommand.enabled = YES;
        rc.togglePlayPauseCommand.enabled = YES;
        rc.nextTrackCommand.enabled = YES;
        rc.previousTrackCommand.enabled = YES;
    } @catch (__unused NSException *e) {}
}

static void CodaGuardRepublish(NSString *reason) {
    if (gCodaGuardRepublishing) return;
    if (!gCodaGoodNowPlaying || gCodaLastPlaybackRate <= 0.01) return;
    if (CodaGuardOtherAudioPlaying()) return;
    MPNowPlayingInfoCenter *center = [MPNowPlayingInfoCenter defaultCenter];
    if (!CodaGuardIsEmptyInfo(center.nowPlayingInfo)) return;

    NSMutableDictionary *info = [gCodaGoodNowPlaying mutableCopy];
    NSNumber *lastElapsed = gCodaGoodNowPlaying[MPNowPlayingInfoPropertyElapsedPlaybackTime];
    double baseElapsed = lastElapsed ? lastElapsed.doubleValue : 0;
    double dt = MAX(0, CFAbsoluteTimeGetCurrent() - gCodaGoodNowPlayingTime);
    info[MPNowPlayingInfoPropertyElapsedPlaybackTime] = @(baseElapsed + dt * gCodaLastPlaybackRate);
    info[MPNowPlayingInfoPropertyPlaybackRate] = @(gCodaLastPlaybackRate);
    if (!info[MPNowPlayingInfoPropertyDefaultPlaybackRate]) {
        info[MPNowPlayingInfoPropertyDefaultPlaybackRate] = @(gCodaLastPlaybackRate);
    }

    gCodaGuardRepublishing = YES;
    center.nowPlayingInfo = info;
    @try { center.playbackState = MPNowPlayingPlaybackStatePlaying; } @catch (__unused NSException *e) {}
    CodaGuardEnableRemoteCommands();
    gCodaGuardRepublishing = NO;
    NSLog(@"[CodaNowPlayingGuard] 已恢复系统 Now Playing (%@) title=%@", reason, info[MPMediaItemPropertyTitle] ?: @"");
}

static void CodaGuardTick(void) {
    CodaGuardEnableRemoteCommands();
    if (!gCodaGoodNowPlaying || gCodaLastPlaybackRate <= 0.01) return;
    if (CodaGuardOtherAudioPlaying()) return;
    MPNowPlayingInfoCenter *center = [MPNowPlayingInfoCenter defaultCenter];
    if (CodaGuardIsEmptyInfo(center.nowPlayingInfo)) {
        CodaGuardRepublish(@"timer");
        return;
    }
    @try {
        if (center.playbackState == MPNowPlayingPlaybackStateStopped) {
            center.playbackState = MPNowPlayingPlaybackStatePlaying;
        }
    } @catch (__unused NSException *e) {}
}

@interface MPNowPlayingInfoCenter (CodaGuard)
- (void)codaGuard_setNowPlayingInfo:(NSDictionary *)info;
@end

@implementation MPNowPlayingInfoCenter (CodaGuard)

- (void)codaGuard_setNowPlayingInfo:(NSDictionary *)info {
    if (CodaGuardIsEmptyInfo(info)) {
        BOOL shouldRestore = !gCodaGuardRepublishing &&
            gCodaGoodNowPlaying && gCodaLastPlaybackRate > 0.01 &&
            CFAbsoluteTimeGetCurrent() - gCodaGoodNowPlayingTime < 600.0 &&
            !CodaGuardOtherAudioPlaying();
        [self codaGuard_setNowPlayingInfo:info];
        if (shouldRestore) {
            dispatch_async(dispatch_get_main_queue(), ^{
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.12 * NSEC_PER_SEC)),
                               dispatch_get_main_queue(), ^{
                    CodaGuardRepublish(@"empty-write");
                });
            });
        }
        return;
    }

    id title = info[MPMediaItemPropertyTitle];
    if ([title isKindOfClass:[NSString class]] && [(NSString *)title length] > 0) {
        NSNumber *rate = info[MPNowPlayingInfoPropertyPlaybackRate];
        if (rate) gCodaLastPlaybackRate = rate.doubleValue;
        gCodaGoodNowPlaying = [info copy];
        gCodaGoodNowPlayingTime = CFAbsoluteTimeGetCurrent();
    }
    [self codaGuard_setNowPlayingInfo:info];
}

@end

static void CodaGuardInstall(void) {
    if (gCodaGuardInstalled) return;
    gCodaGuardInstalled = YES;
    Class cls = [MPNowPlayingInfoCenter class];
    Method orig = class_getInstanceMethod(cls, @selector(setNowPlayingInfo:));
    Method repl = class_getInstanceMethod(cls, @selector(codaGuard_setNowPlayingInfo:));
    if (orig && repl && orig != repl) {
        method_exchangeImplementations(orig, repl);
    }
    CodaGuardEnableRemoteCommands();

    dispatch_queue_t q = dispatch_get_main_queue();
    gCodaGuardTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, q);
    if (gCodaGuardTimer) {
        dispatch_source_set_timer(gCodaGuardTimer,
                                  dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)),
                                  (uint64_t)(1.0 * NSEC_PER_SEC), (uint64_t)(0.2 * NSEC_PER_SEC));
        dispatch_source_set_event_handler(gCodaGuardTimer, ^{ CodaGuardTick(); });
        dispatch_resume(gCodaGuardTimer);
    }
}

__attribute__((constructor))
static void CodaNowPlayingGuardInit(void) {
    @autoreleasepool {
        CodaGuardInstall();
    }
}
