package com.example.goldfish_mobile

import android.os.Bundle
import android.util.Log
import io.flutter.embedding.android.FlutterActivity

class MainActivity: FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        // ⚡ Tambahkan ini untuk debug load libmbrainSDK
        try {
            System.loadLibrary("mbrainSDK") // nama .so tanpa "lib" dan ".so"
            Log.d("Mbrain", "libmbrainSDK loaded successfully!")
        } catch (e: UnsatisfiedLinkError) {
            Log.e("Mbrain", "Failed to load libmbrainSDK: ${e.message}")
        }
    }
}