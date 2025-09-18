//
//  LiveActivityView.swift
//  iosApp
//
//  Created by Jubal Jacob on 17/09/25.
//

import SwiftUI
import ComposeApp


class IOSNativeViewFactory: NativeViewFactory {
    static var shared = IOSNativeViewFactory()
    func createLiveActivityView(title: String, onClick: @escaping () -> Void) -> UIViewController {
        let view = LiveActivityView(title: title, onClick: onClick)
        
        return UIHostingController(rootView: view)
    }


}

struct LiveActivityView: View {
    var title: String
    var onClick: () -> Void
    var body: some View {
        Button {
            onClick()
        } label: {
            Text(title)
                .font(.title)
        }
    }
}

