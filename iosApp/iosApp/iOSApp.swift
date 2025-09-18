import SwiftUI
import ComposeApp

@main
struct iOSApp: App {
    
    init() {
        NativeLiveActivity_iosKt.nativeResponseProvider = IOSNativeLiveActivityInteractionProvider()
    }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
