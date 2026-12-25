package com.hifi.musicplayer.hifi_music_player.audio

import android.content.Context
import android.media.AudioManager

/**
 * Coordinates Android-specific audio focus, routing, and future MediaSession lifecycle.
 */
class AudioServiceCoordinator(context: Context) {
    private val audioManager =
        context.getSystemService(Context.AUDIO_SERVICE) as AudioManager

    fun isWiredOrUsbOutputConnected(): Boolean {
        val devices = audioManager.getDevices(AudioManager.GET_DEVICES_OUTPUTS)
        return devices.any { device ->
            device.type == android.media.AudioDeviceInfo.TYPE_WIRED_HEADSET ||
                device.type == android.media.AudioDeviceInfo.TYPE_WIRED_HEADPHONES ||
                device.type == android.media.AudioDeviceInfo.TYPE_USB_DEVICE ||
                device.type == android.media.AudioDeviceInfo.TYPE_USB_HEADSET
        }
    }
}
