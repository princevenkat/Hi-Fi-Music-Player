package com.hifi.musicplayer.hifi_music_player

import com.hifi.musicplayer.hifi_music_player.audio.AudioEngineEventApi
import com.hifi.musicplayer.hifi_music_player.audio.AudioEngineHostApi
import com.hifi.musicplayer.hifi_music_player.audio.NativeAudioBridge
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    private var nativeAudioBridge: NativeAudioBridge? = null
    private var eventApi: AudioEngineEventApi? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val bridge = NativeAudioBridge()
        nativeAudioBridge = bridge
        AudioEngineHostApi.setUp(flutterEngine.dartExecutor.binaryMessenger, bridge)
        eventApi = AudioEngineEventApi(flutterEngine.dartExecutor.binaryMessenger)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        AudioEngineHostApi.setUp(flutterEngine.dartExecutor.binaryMessenger, null)
        nativeAudioBridge?.disposeEngine()
        nativeAudioBridge = null
        eventApi = null
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
