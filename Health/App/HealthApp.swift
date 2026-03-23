//
//  HealthApp.swift
//  Health
//
//  Created by Rahul on 3/23/26.
//

import SwiftUI

@main
struct HealthApp: App {
    @StateObject private var assessmentStore = AssessmentStore()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(assessmentStore)
        }
    }
}
