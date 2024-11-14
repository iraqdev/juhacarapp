//package com.hayderoz.juhacarappapp
//
//import io.flutter.embedding.android.FlutterActivity
//
//class MainActivity: FlutterActivity()


package com.hayderoz.juhacarapp


import android.content.ContentResolver
import android.content.Context
import android.media.RingtoneManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.*


class MainActivity: FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "dexterx.dev/com.hayderoz.juhacarapp").setMethodCallHandler { call, result ->
            if ("drawableToUri" == call.method) {
                val resourceId = this@MainActivity.resources.getIdentifier(call.arguments as String, "drawable", this@MainActivity.packageName)
                result.success(resourceToUriString(this@MainActivity.applicationContext, resourceId))
            }
            if ("getAlarmUri" == call.method) {
                result.success(RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM).toString())
            }
        }
    }

    private fun resourceToUriString(context: Context, resId: Int): String? {
        return (ContentResolver.SCHEME_ANDROID_RESOURCE + "://"
                + context.resources.getResourcePackageName(resId)
                + "/"
                + context.resources.getResourceTypeName(resId)
                + "/"
                + context.resources.getResourceEntryName(resId))
    }
}
//import android.os.Bundle // Import this for Bundle
//import android.app.NotificationChannel
//import android.app.NotificationManager
//import android.os.Build
//import io.flutter.embedding.android.FlutterActivity
//import android.net.Uri
//import android.media.AudioAttributes
//class MainActivity: FlutterActivity() {
//    override fun onCreate(savedInstanceState: Bundle?) {
//        super.onCreate(savedInstanceState)
//
//        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
//            val soundUri = Uri.parse("android.resource://" + packageName + "/" + R.raw.sound)
////            val soundUri = Uri.parse("android.resource://com.hayderoz.juhacarapp/res/raw/sound")
//            val attributes = AudioAttributes.Builder()
//                .setUsage(AudioAttributes.USAGE_NOTIFICATION)
//                .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
//                .build()
//
//            val channel = NotificationChannel(
//                "juha_channel_general", // Channel ID
//                "General Notifications", // Channel name
//                NotificationManager.IMPORTANCE_DEFAULT
//            )
//            channel.description = "This channel is used for general notifications."
//            channel.setSound(soundUri, attributes) // Set the custom sound
//
//            val manager = getSystemService(NotificationManager::class.java)
//            manager.createNotificationChannel(channel)
//        }
//    }
//}



//package com.hayderoz.juhacarapp
//
//import io.flutter.embedding.android.FlutterActivity
//
//class MainActivity: FlutterActivity()