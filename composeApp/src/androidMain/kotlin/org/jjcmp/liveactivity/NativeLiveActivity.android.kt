package org.jjcmp.liveactivity

import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier

@Composable
actual fun NativeLiveActivtiy(
    title: String,
    onClick: () -> Unit,
    modifier: Modifier
) {
    Button(onClick = onClick,
        modifier = modifier) {
        Text(title)
    }
}