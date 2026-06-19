//
//  ContentView.swift
//  PerfectLocalAI
//
//  Main UI with Tab Navigation
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeScreen()
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(0)
            
            ChatScreen()
                .tabItem {
                    Label("Chat", systemImage: "message")
                }
                .tag(1)
            
            ModelLibraryScreen()
                .tabItem {
                    Label("Library", systemImage: "arrow.down.circle")
                }
                .tag(2)
            
            SettingsScreen()
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
                .tag(3)
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(ModelLibraryViewModel.shared)
        .environmentObject(InferenceViewModel.shared)
}