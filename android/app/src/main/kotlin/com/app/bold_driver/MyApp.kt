package com.app.bold_driver
import android.app.Application
import io.maido.intercom.IntercomFlutterPlugin

class MyApp : Application() {
  override fun onCreate() {
    super.onCreate()

    // Add this line with your keys
    IntercomFlutterPlugin.initSdk(this, appId = "iu9cey87", androidApiKey = "android_sdk-2f1d8ba99f6b7d9a481d2631f89de3f9ee440489")
  }
}