//
//  IOSNativeLiveActivityInteractionProvider.swift
//  iosApp
//
//  Created by Jubal Jacob on 17/09/25.
//

import Foundation
import ComposeApp
import ActivityKit

class IOSNativeLiveActivityInteractionProvider: NativeLiveActivityInteractionProvider {
    func startActivity(title: String, subheading: String? = nil, startState: String) async -> String? {
        let attributes = makeCustomAttributes(title: title, subheading: subheading)
        let state = LiveActivityAttributes.ContentState(dynamicText: startState)
        let manager = GenericLiveActivityManager<LiveActivityAttributes>()
        do {
            let token = try await manager.startActivity(
                attributes: attributes,
                initialState: state
            )
            return token
        } catch {
            print("Failed to start Live Activity: \(error)")
            return nil
        }
    }

    func updateActivity(newState: String) {
        Task {
            do {
                let manager = GenericLiveActivityManager<LiveActivityAttributes>()
                let updatedState = LiveActivityAttributes.ContentState(dynamicText: newState)
                try await manager.updateActivity(state: updatedState)
            } catch {
                print("Failed to update Live Activity: \(error)")
            }
        }
    }
}
