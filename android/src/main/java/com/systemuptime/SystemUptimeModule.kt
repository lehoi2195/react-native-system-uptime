package com.systemuptime

import android.os.SystemClock
import com.facebook.react.bridge.ReactApplicationContext
import com.facebook.react.module.annotations.ReactModule

@ReactModule(name = SystemUptimeModule.NAME)
class SystemUptimeModule(reactContext: ReactApplicationContext) :
  NativeSystemUptimeSpec(reactContext) {

  override fun getName(): String {
    return NAME
  }

  override fun getUptimeMs(): Double {
    return SystemClock.elapsedRealtime().toDouble()
  }

  override fun getUptimeUs(): Double {
    return SystemClock.elapsedRealtime().toDouble() * 1000.0
  }

  companion object {
    const val NAME = "SystemUptime"
  }
}
