//
//  SettingsScreen.swift
//  PerfectLocalAI
//

import SwiftUI

struct SettingsScreen: View {
    @EnvironmentObject var inferenceVM: InferenceViewModel
    @EnvironmentObject var libraryVM: ModelLibraryViewModel
    @State private var memoryLimit: Double = 2048
    
    var body: some View {
        NavigationView {
            Form {
                Section("Inference Engine") {
                    Picker("Mode", selection: .constant(inferenceVM.isLocalMode ? 0 : 1)) {
                        Text("On-Device (Privacy Focused)").tag(0)
                        Text("Cloud (High Performance)").tag(1)
                    }
                    .onChange(of: inferenceVM.isLocalMode) { _, newValue in
                        inferenceVM.setMode(local: newValue == 0)
                    }
                }
                
                Section("Memory Management") {
                    HStack {
                        Image(systemName: "memorychip")
                        Text("Memory Limit: \(Int(memoryLimit)) MB")
                    }
                    
                    Slider(value: $memoryLimit, in: 512...4096, step: 256)
                }
                
                Section("About") {
                    HStack {
                        Image(systemName: "info.circle")
                        VStack(alignment: .leading) {
                            Text("Perfect Local AI")
                                .font(.headline)
                            Text("Version 1.0")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Link("View on GitHub", destination: URL(string: "https://github.com")!)
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsScreen()
        .environmentObject(InferenceViewModel.shared)
        .environmentObject(ModelLibraryViewModel.shared)
}