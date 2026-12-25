package com.switch.skipselfie

import android.accessibilityservice.AccessibilityService
import android.view.accessibility.AccessibilityEvent
import android.view.accessibility.AccessibilityNodeInfo
import android.util.Log

class SelfieSkipperService : AccessibilityService() {

    companion object {
        private const val TAG = "SwitchSkipper"
    }

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        if (event?.eventType == AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED || 
            event?.eventType == AccessibilityEvent.TYPE_WINDOW_CONTENT_CHANGED) {
            
            val root = rootInActiveWindow ?: return
            Log.d(TAG, "Window changed: ${event.className}")
            findAndClickSkipButton(root)
        }
    }

    private fun findAndClickSkipButton(node: AccessibilityNodeInfo) {
        // البحث عن زر "I'M READY"
        val readyButtons = node.findAccessibilityNodesByText("I'M READY")
        
        for (button in readyButtons) {
            if (button.isClickable) {
                Log.d(TAG, "Found Ready Button! Clicking...")
                button.performAction(AccessibilityNodeInfo.ACTION_CLICK)
                return
            }
        }
    }

    override fun onInterrupt() {
        Log.d(TAG, "Service Interrupted")
    }
}
