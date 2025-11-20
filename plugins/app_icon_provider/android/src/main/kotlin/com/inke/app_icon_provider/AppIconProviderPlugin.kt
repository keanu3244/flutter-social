package com.inke.app_icon_provider

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.drawable.AdaptiveIconDrawable
import android.graphics.drawable.BitmapDrawable
import android.graphics.drawable.Drawable
import androidx.annotation.NonNull
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream

class AppIconProviderPlugin : FlutterPlugin, MethodChannel.MethodCallHandler {
    private lateinit var channel: MethodChannel
    private var applicationContext: android.content.Context? = null

    override fun onAttachedToEngine(@NonNull binding: FlutterPlugin.FlutterPluginBinding) {
        applicationContext = binding.applicationContext
        channel = MethodChannel(binding.binaryMessenger, "app_icon_provider")
        channel.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(@NonNull binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
        applicationContext = null
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        if (call.method == "getAppIcon") {
            try {
                val context = applicationContext ?: return result.error(
                    "NO_CONTEXT",
                    "Context is null",
                    null
                )
                val drawable = context.packageManager.getApplicationIcon(context.packageName)
                val bitmap = drawable.toBitmapOrNull()
                if (bitmap == null) {
                    result.error("ICON_CONVERT_FAILED", "无法转换应用图标", null)
                    return
                }
                val stream = ByteArrayOutputStream()
                bitmap.compress(Bitmap.CompressFormat.PNG, 100, stream)
                result.success(stream.toByteArray())
            } catch (e: Exception) {
                result.error("ICON_FETCH_FAILED", e.localizedMessage, null)
            }
        } else {
            result.notImplemented()
        }
    }
}

private fun Drawable.toBitmapOrNull(): Bitmap? {
    return when (this) {
        is BitmapDrawable -> this.bitmap
        is AdaptiveIconDrawable -> {
            val width = intrinsicWidth.takeIf { it > 0 } ?: 120
            val height = intrinsicHeight.takeIf { it > 0 } ?: 120
            val bmp = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
            val canvas = Canvas(bmp)
            this.setBounds(0, 0, canvas.width, canvas.height)
            this.draw(canvas)
            bmp
        }
        else -> {
            val width = intrinsicWidth.takeIf { it > 0 } ?: 120
            val height = intrinsicHeight.takeIf { it > 0 } ?: 120
            val bmp = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
            val canvas = Canvas(bmp)
            setBounds(0, 0, canvas.width, canvas.height)
            draw(canvas)
            bmp
        }
    }
}
