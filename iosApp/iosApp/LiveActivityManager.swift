//
//  LiveActivityManager.swift
//  iosApp
//
//  Created by Jubal Jacob on 17/09/25.
//

import Foundation
import ActivityKit

/// Protocol to wrap attribute + state types
protocol LiveActivityModel: ActivityAttributes {
    associatedtype State: Codable & Hashable
}



/// Generic manager for Live Activities
final class GenericLiveActivityManager<Attributes: ActivityAttributes> where Attributes.ContentState: Codable & Hashable {
    
    private var activity: Activity<Attributes>? = nil
    
    init() {}
    
    /// Start an activity with given static attributes and initial dynamic state
    func startActivity(
        attributes: Attributes,
        initialState: Attributes.ContentState,
        staleDate: Date? = nil
    ) async throws -> String? {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else {
            throw LiveActivityError.activitiesNotEnabled
        }
        
        // If already an activity, optionally end or ignore
        if let existing = activity {
            // optionally: end existing or do nothing
            await existing.end(using: initialState, dismissalPolicy: .immediate)
            activity = nil
        }
        
        // Request a new activity
        let act = try Activity<Attributes>.request(
            attributes: attributes,
            content: .init(state: initialState, staleDate: staleDate),
            pushType: .token
        )
        self.activity = act
        // Fetch push token asynchronously and return as hex string
        if #available(iOS 16.1, *) {
            if let token = await act.pushToken {
                let hex = token.map { String(format: "%02x", $0) }.joined()
                return hex
            }
        }
        return nil
    }
    
    /// Update the current activity's dynamic state
    func updateActivity(state: Attributes.ContentState) async throws {
        guard let act = activity else {
            throw LiveActivityError.noActiveActivity
        }
        await act.update(using: state)
    }
    
    /// End the activity
    func endActivity(finalState: Attributes.ContentState) async throws {
        guard let act = activity else {
            throw LiveActivityError.noActiveActivity
        }
        await act.end(using: finalState, dismissalPolicy: .immediate)
        self.activity = nil
    }
    
    /// Optional: get push token for updates via push
    func observePushTokenUpdates() {
        guard let act = activity else { return }
        if #available(iOS 16.1, *) {
            Task {
                for await token in act.pushTokenUpdates {
                    let hex = token.map { String(format: "%02x", $0) }.joined()
                    // call some callback or send token to server
                    print("New push token: \(hex)")
                }
            }
        }
    }
}

/// Errors
enum LiveActivityError: Error {
    case activitiesNotEnabled
    case noActiveActivity
}
