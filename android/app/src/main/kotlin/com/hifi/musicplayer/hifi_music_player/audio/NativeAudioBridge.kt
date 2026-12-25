package com.hifi.musicplayer.hifi_music_player.audio

import android.util.Log

/**
 * JNI bridge to the C++17 `hifi_audio_engine` shared library and Oboe scaffold.
 */
class NativeAudioBridge : AudioEngineHostApi {
    companion object {
        private const val TAG = "NativeAudioBridge"

        init {
            System.loadLibrary("hifi_audio_engine")
        }
    }

    private var initialized = false

    private external fun nativeIsOboeLinked(): Boolean
    private external fun nativeIsAAudioSupported(): Boolean
    private external fun nativeGetOboeVersion(): String

    override fun getCapabilities(): EngineCapabilities {
        return EngineCapabilities(
            oboeLinked = nativeIsOboeLinked(),
            aaudioSupported = nativeIsAAudioSupported(),
            oboeVersion = nativeGetOboeVersion(),
            playbackImplemented = false,
            dsdSupported = false,
        )
    }

    override fun initializeEngine() {
        if (initialized) return
        initialized = true
        Log.i(TAG, "Audio engine scaffold initialized (Oboe ${nativeGetOboeVersion()})")
    }

    override fun disposeEngine() {
        initialized = false
        Log.i(TAG, "Audio engine scaffold disposed")
    }
}
