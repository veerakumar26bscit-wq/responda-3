package com.responda.legalawarness

import android.content.Intent
import android.net.Uri
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val dialerChannel = "com.responda.legalawarness/dialer"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, dialerChannel)
            .setMethodCallHandler { call, result ->
                if (call.method == "dial") {
                    val number = call.argument<String>("number")
                    if (number.isNullOrBlank()) {
                        result.error("INVALID_NUMBER", "Phone number is empty", null)
                    } else {
                        val intent = Intent(Intent.ACTION_DIAL, Uri.parse("tel:$number"))
                        startActivity(intent)
                        result.success(null)
                    }
                } else {
                    result.notImplemented()
                }
            }
    }
}
