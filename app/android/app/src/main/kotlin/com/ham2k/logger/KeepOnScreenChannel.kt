package com.ham2k.logger

import android.app.ActivityManager
import android.content.Context
import android.util.Log
import androidx.lifecycle.Lifecycle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

// Holding the app on screen for kiosk mode (docs/design/kiosk.md): Android's
// screen pinning. The Dart side is WindowChromeService.keepOnScreen, on the
// channel the desktop runners answer it on.
//
// Android asks whoever is at the device to agree before it pins, unless this
// app is the device owner's to lock, and lets them unpin with a gesture.
// Whether that then asks for the screen lock is a setting of the device's
// that no app can read or change.
class KeepOnScreenChannel(private val activity: FlutterActivity, messenger: BinaryMessenger) :
  MethodChannel.MethodCallHandler {

  companion object {
    const val CHANNEL = "ham2k/window_chrome"
  }

  private val channel = MethodChannel(messenger, CHANNEL).also { it.setMethodCallHandler(this) }
  private var keep = false

  fun dispose() {
    channel.setMethodCallHandler(null)
  }

  override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
    if (call.method != "keepOnScreen") {
      result.notImplemented()
      return
    }
    keep = call.arguments == true
    try {
      if (keep) pin() else unpin()
      result.success(null)
    } catch (e: RuntimeException) {
      result.error("pin_failed", e.message, null)
    }
  }

  // From the activity's own resume and never from the window's focus, which
  // Android's question itself takes and gives back: a refusal would be asked
  // about again, at once and for ever.
  fun onResume() {
    try {
      if (keep) pin()
    } catch (e: RuntimeException) {
      Log.w("keep-on-screen", "could not pin the app", e)
    }
  }

  // Only the activity in front can be pinned; one still on its way there is
  // pinned by its onResume.
  private fun pin() {
    if (!activity.lifecycle.currentState.isAtLeast(Lifecycle.State.RESUMED)) return
    if (!pinned) activity.startLockTask()
  }

  private fun unpin() {
    if (pinned) activity.stopLockTask()
  }

  private val pinned: Boolean
    get() = (activity.getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager).lockTaskModeState != ActivityManager.LOCK_TASK_MODE_NONE
}
