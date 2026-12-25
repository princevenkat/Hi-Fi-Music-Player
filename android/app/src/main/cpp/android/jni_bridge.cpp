#include <jni.h>
#include <string>

#include "android/oboe_output_scaffold.h"

extern "C" {

JNIEXPORT jboolean JNICALL
Java_com_hifi_musicplayer_hifi_1music_1player_audio_NativeAudioBridge_nativeIsOboeLinked(
    JNIEnv* /* env */,
    jobject /* thiz */) {
    const auto status = hifi::android_audio::queryOboeScaffoldStatus();
    return status.oboeLinked ? JNI_TRUE : JNI_FALSE;
}

JNIEXPORT jboolean JNICALL
Java_com_hifi_musicplayer_hifi_1music_1player_audio_NativeAudioBridge_nativeIsAAudioSupported(
    JNIEnv* /* env */,
    jobject /* thiz */) {
    const auto status = hifi::android_audio::queryOboeScaffoldStatus();
    return status.aaudioSupported ? JNI_TRUE : JNI_FALSE;
}

JNIEXPORT jstring JNICALL
Java_com_hifi_musicplayer_hifi_1music_1player_audio_NativeAudioBridge_nativeGetOboeVersion(
    JNIEnv* env,
    jobject /* thiz */) {
    const auto status = hifi::android_audio::queryOboeScaffoldStatus();
    const std::string version = std::to_string(status.oboeVersionMajor) + "." +
                                std::to_string(status.oboeVersionMinor) + "." +
                                std::to_string(status.oboeVersionPatch);
    return env->NewStringUTF(version.c_str());
}

}  // extern "C"
