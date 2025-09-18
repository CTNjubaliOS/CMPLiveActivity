package org.jjcmp.liveactivity

import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.window.ComposeUIViewController

val localNativeViewFactory = staticCompositionLocalOf<NativeViewFactory> {
    error("No View Factory Provided")
}

fun MainViewController(
    nativeViewFactory: NativeViewFactory
) = ComposeUIViewController {
    CompositionLocalProvider(value = localNativeViewFactory provides nativeViewFactory) {
        App()
    }
}