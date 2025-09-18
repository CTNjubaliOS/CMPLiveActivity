package org.jjcmp.liveactivity

interface Platform {
    val name: String
}

expect fun getPlatform(): Platform