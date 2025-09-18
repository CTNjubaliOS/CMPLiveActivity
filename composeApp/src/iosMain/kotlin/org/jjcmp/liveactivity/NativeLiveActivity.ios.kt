package org.jjcmp.liveactivity

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.runtime.Composable
import androidx.compose.runtime.rememberCoroutineScope
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.launch
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import androidx.compose.ui.viewinterop.UIKitViewController

@Composable
actual fun NativeLiveActivtiy(
    title: String,
    onClick: () -> Unit,
    modifier: Modifier
) {
    val factory = localNativeViewFactory.current
    val scope = rememberCoroutineScope()
    UIKitViewController(
        modifier = modifier
            .fillMaxWidth()
            .padding(horizontal = 20.dp)
            .height(50.dp),
        factory = {
            factory.createLiveActivityView(
                title = title,
                onClick = {
                    scope.launch {
                        val str = nativeResponseProvider.startActivity(
                            title = "Starbucks",
                            subheading = "Order 123",
                            startState = "Your order is being prepared."
                        )
                        println("APNS token: $str")
                    }
                }
            )
        }
    )
}

interface NativeLiveActivityInteractionProvider {
    suspend fun startActivity(title: String,subheading: String? = null,startState: String): String?
}

lateinit var nativeResponseProvider: NativeLiveActivityInteractionProvider