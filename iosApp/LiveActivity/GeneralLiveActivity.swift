//
//  GeneralLiveActivity.swift
//  LiveActivity
//
//  Created by Jubal Jacob on 17/09/25.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct LiveActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var dynamicText: String
    }

    // Fixed non-changing properties about your activity go here!
    var staticText: String
    var subheading: String? = nil
}
func makeCustomAttributes(
    title: String,
    subheading: String? = nil
//    imageURL: URL? = nil,
//    imagePlacement: CustomizableLiveActivityAttributes.ImagePlacement = .leading,
//    titleFont: Font = .title2,
//    titleColor: Color = .primary,
//    backgroundTint: Color = .black,
//    actionForegroundColor: Color = .white
) -> LiveActivityAttributes {
    return LiveActivityAttributes(
        staticText: title,
        subheading: subheading
    )
}

struct GeneralLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: LiveActivityAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack(spacing: 2) {
                Text("\(context.attributes.staticText)")
                    .font(.largeTitle)
                    .foregroundStyle(Color.orange)
                if let subheading = context.attributes.subheading {
                    Text("\(subheading)")
                        .font(.body)
                        .foregroundStyle(Color.orange.opacity(0.6))
                }
                Text("\(context.state.dynamicText)")
                    .font(.subheadline)
                    .foregroundStyle(Color.white.opacity(0.8))
                    .padding(.vertical,8)
            }
            .activityBackgroundTint(Color.black.opacity(0.9))
            .activitySystemActionForegroundColor(Color.white)

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.leading) {
                    Text("Leading")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Trailing")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Bottom \(context.state.dynamicText)")
                    // more content
                }
            } compactLeading: {
                Text("L")
            } compactTrailing: {
                Text("T \(context.state.dynamicText)")
            } minimal: {
                Text(context.state.dynamicText)
            }
            .widgetURL(URL(string: "http://www.apple.com"))
            .keylineTint(Color.red)
        }
    }
}

extension LiveActivityAttributes {
    fileprivate static var preview: LiveActivityAttributes {
        LiveActivityAttributes(staticText: "World")
    }
}

extension LiveActivityAttributes.ContentState {
    fileprivate static var smiley: LiveActivityAttributes.ContentState {
        LiveActivityAttributes.ContentState(dynamicText: "😀")
     }
     
     fileprivate static var starEyes: LiveActivityAttributes.ContentState {
         LiveActivityAttributes.ContentState(dynamicText: "🤩")
     }
}

#Preview("Notification", as: .content, using: LiveActivityAttributes.preview) {
   GeneralLiveActivity()
} contentStates: {
    LiveActivityAttributes.ContentState.smiley
    LiveActivityAttributes.ContentState.starEyes
}

