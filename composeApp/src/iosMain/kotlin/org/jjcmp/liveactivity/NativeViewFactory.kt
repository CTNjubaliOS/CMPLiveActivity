package org.jjcmp.liveactivity

import platform.UIKit.UIViewController

interface NativeViewFactory {
    fun createLiveActivityView(
        title: String,
        onClick: () -> Unit,
    ): UIViewController
}