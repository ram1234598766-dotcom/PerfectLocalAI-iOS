//
//  PerfectLocalAIApp.swift
//  PerfectLocalAI
//
//  Created on AI-Powered Future.
//  Local AI for iPhone & iPad
//

import SwiftUI

@main
struct PerfectLocalAIApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(ModelLibraryViewModel.shared)
                .environmentObject(InferenceViewModel.shared)
        }
    }
}