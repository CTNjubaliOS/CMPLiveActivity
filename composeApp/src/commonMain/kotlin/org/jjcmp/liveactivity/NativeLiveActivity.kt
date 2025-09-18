package org.jjcmp.liveactivity

import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier

@Composable
expect fun NativeLiveActivtiy(
    title: String,
    onClick: () -> Unit,
    modifier: Modifier = Modifier
)