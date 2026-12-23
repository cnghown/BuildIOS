#if __IPHONE_OS_VERSION_MAX_ALLOWED
#import <AVFoundation/AVFoundation.h>

extern "C" void _ConfigureUnityGameAudioSession()
{
    AVAudioSession *session = [AVAudioSession sharedInstance];
    NSError *error = nil;

    [session setCategory:AVAudioSessionCategoryPlayback error:&error];
    [session setActive:YES error:&error];
}
#endif
