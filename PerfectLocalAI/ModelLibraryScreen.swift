//
//  ModelLibraryScreen.swift
//  PerfectLocalAI
//

import SwiftUI

struct ModelLibraryScreen: View {
    @EnvironmentObject var viewModel: ModelLibraryViewModel
    @EnvironmentObject var inferenceVM: InferenceViewModel
    @State private var deviceInfo = DeviceInfo()
    
    struct DeviceInfo {
        let name = UIDevice.current.name
        let model = UIDevice.current.model
        let systemVersion = UIDevice.current.systemVersion
        let ramGB: Float = getTotalRam()
        
        static func getTotalRam() -> Float {
            // iOS doesn't expose total RAM easily, estimate based on device
            return 6.0 // Default estimate, can be improved with device detection
        }
    }
    
    var body: some View {
        NavigationView {
            List {
                // Device Info Section
                Section {
                    HStack {
                        Image(systemName: "iphone")
                        VStack(alignment: .leading) {
                            Text(deviceInfo.name)
                                .font(.headline)
                            Text("\(deviceInfo.model) • iOS \(deviceInfo.systemVersion) • ~\(Int(deviceInfo.ramGB))GB RAM")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                } header: {
                    Text("Your Device")
                }
                
                // Recommendation
                Section {
                    HStack {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        VStack(alignment: .leading) {
                            Text("Recommended for \(deviceInfo.model.contains("iPad") ? "iPad" : "iPhone")")
                                .font(.headline)
                            Text(deviceInfo.ramGB < 4 ? "TinyLlama (1.1B) - Best for limited RAM" : "Phi-3 Mini (3.8B) - Optimal performance")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                } header: {
                    Text("Recommendation")
                }
                
                // Models List
                Section("Available Models") {
                    ForEach(viewModel.models) { model in
                        ModelRow(
                            model: model,
                            isActive: viewModel.activeModelId == model.id,
                            downloadProgress: viewModel.downloadProgress[model.id] ?? 0
                        )
                        .contentShape(Rectangle())
                        .onTapGesture {
                            handleModelTap(model)
                        }
                    }
                }
            }
            .navigationTitle("Model Library")
            .listStyle(InsetGroupedListStyle())
        }
    }
    
    private func handleModelTap(_ model: AIModel) {
        switch model.status {
        case .available:
            viewModel.downloadModel(model)
        case .downloaded:
            if viewModel.activeModelId != model.id {
                viewModel.selectModel(model)
            }
        case .downloading:
            break
        }
    }
}

struct ModelRow: View {
    let model: AIModel
    let isActive: Bool
    let downloadProgress: Float
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(model.name)
                        .font(.headline)
                    
                    if Float(model.parameters) ?? 0 >= 3.0 {
                        Text(model.parameters)
                            .font(.caption)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.green.opacity(0.2))
                            .foregroundColor(.green)
                            .cornerRadius(4)
                    }
                }
                
                Text("\(model.category) • \(model.sizeMb) MB • \(model.parameters) params")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Text(model.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                
                if model.status == .downloading && downloadProgress > 0 {
                    ProgressView(value: downloadProgress)
                        .progressViewStyle(LinearProgressViewStyle())
                        .padding(.top, 4)
                    
                    Text("Downloading... \(Int(downloadProgress * 100))%")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            if isActive {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.blue)
            }
            
            actionButton
        }
        .padding(.vertical, 4)
    }
    
    @ViewBuilder
    var actionButton: some View {
        switch model.status {
        case .available:
            Button(action: {}) {
                Label("Download", systemImage: "arrow.down.circle")
                    .font(.caption)
            }
        case .downloading:
            ProgressView()
                .scaleEffect(0.8)
        case .downloaded:
            if isActive {
                Text("Active")
                    .font(.caption)
                    .foregroundColor(.blue)
            } else {
                Button(action: {}) {
                    Text("Select")
                        .font(.caption)
                }
            }
        }
    }
}

#Preview {
    ModelLibraryScreen()
        .environmentObject(ModelLibraryViewModel.shared)
        .environmentObject(InferenceViewModel.shared)
}