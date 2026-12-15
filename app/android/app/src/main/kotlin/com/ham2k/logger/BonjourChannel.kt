package com.ham2k.logger

import android.content.Context
import android.net.nsd.NsdManager
import android.net.nsd.NsdServiceInfo
import android.util.Log
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

// Advertising the service instances the app publishes over mDNS
// (hdxip_mdns_io.dart), through the platform's NsdManager: Android holds
// port 5353 itself, and answering there from the app would need a Wi-Fi
// multicast lock held for as long as the advertisement lives. Browsing is
// the app's own one-shot queries, which need neither.
//
// The same channel name as iOS's and macOS's, and the same two calls.
class BonjourChannel(context: Context, messenger: BinaryMessenger) : MethodChannel.MethodCallHandler {

  companion object {
    const val CHANNEL = "ham2k/bonjour"
    private const val TAG = "bonjour"
  }

  private val nsd = context.getSystemService(Context.NSD_SERVICE) as NsdManager
  private val channel = MethodChannel(messenger, CHANNEL).also { it.setMethodCallHandler(this) }
  private val registrations = mutableMapOf<Int, NsdManager.RegistrationListener>()
  private var nextId = 1

  fun dispose() {
    channel.setMethodCallHandler(null)
    registrations.values.forEach { unregister(it) }
    registrations.clear()
  }

  override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
    when (call.method) {
      "publish" -> {
        val type = call.argument<String>("type")
        val name = call.argument<String>("name")
        val port = call.argument<Int>("port")
        if (type == null || name == null || port == null) {
          result.error("bad-args", "publish needs a type, a name and a port", null)
          return
        }
        val info = NsdServiceInfo().apply {
          serviceName = name
          serviceType = type.trimEnd('.')
          setPort(port)
          (call.argument<Map<String, String>>("txt") ?: emptyMap()).forEach { (key, value) -> setAttribute(key, value) }
        }
        // NsdManager renames the instance itself when another on the
        // network already holds its name.
        val listener = object : NsdManager.RegistrationListener {
          override fun onServiceRegistered(info: NsdServiceInfo) {}
          override fun onRegistrationFailed(info: NsdServiceInfo, errorCode: Int) {
            Log.w(TAG, "publish of ${info.serviceName} failed: $errorCode")
          }
          override fun onServiceUnregistered(info: NsdServiceInfo) {}
          override fun onUnregistrationFailed(info: NsdServiceInfo, errorCode: Int) {
            Log.w(TAG, "unpublish of ${info.serviceName} failed: $errorCode")
          }
        }
        try {
          nsd.registerService(info, NsdManager.PROTOCOL_DNS_SD, listener)
        } catch (e: Exception) {
          result.error("publish-failed", e.message, null)
          return
        }
        val id = nextId++
        registrations[id] = listener
        result.success(id)
      }
      "unpublish" -> {
        call.argument<Int>("id")?.let { id -> registrations.remove(id)?.let { unregister(it) } }
        result.success(null)
      }
      else -> result.notImplemented()
    }
  }

  private fun unregister(listener: NsdManager.RegistrationListener) {
    try {
      nsd.unregisterService(listener)
    } catch (e: IllegalArgumentException) {
      // Never registered: its registration failed.
    }
  }
}
