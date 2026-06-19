//
//  ModelLibraryViewModel.swift
//  PerfectLocalAI
//
//  Handles model download and management
//

import Foundation
import Combine

@MainActor
class ModelLibraryViewModel: ObservableObject {
    static let shared = ModelLibraryViewModel()
    
    @Published var models: [AIModel] = ModelLibrary.models
    @Published var activeModelId: String?
    @Published var downloadingIds: Set<String> = []
    @Published var downloadProgress: [String: Float] = [:]
    
    private let userDefaults = UserDefaults.standard
    private let downloadedKey = "downloadedModels"
    private let activeKey = "activeModel"
    
    private init() {
        loadSavedState()
    }
    
    func loadSavedState() {
        if let saved = userDefaults.array(forKey: downloadedKey) as? [String] {
            updateModelStatus(downloaded: Set(saved))
        }
        activeModelId = userDefaults.string(forKey: activeKey)
    }
    
    func downloadModel(_ model: AIModel) {
        guard !downloadingIds.contains(model.id) else { return }
        
        Task {
            downloadingIds.insert(model.id)
            downloadProgress[model.id] = 0.0
            
            do {
                try await downloadModelFile(model)
                
                // Save to UserDefaults
                var downloaded = userDefaults.array(forKey: downloadedKey) as? [String] ?? []
                if !downloaded.contains(model.id) {
                    downloaded.append(model.id)
                    userDefaults.set(downloaded, forKey: downloadedKey)
                }
                
                downloadingIds.remove(model.id)
                downloadProgress.removeValue(forKey: model.id)
                updateModelStatus(downloaded: Set(downloaded))
                
                print("Model downloaded: \(model.name)")
            } catch {
                print("Download failed: \(error)")
                downloadingIds.remove(model.id)
                downloadProgress.removeValue(forKey: model.id)
            }
        }
    }
    
    func downloadModelFile(_ model: AIModel) async throws {
        guard let url = URL(string: model.modelUrl) else {
            throw NSError(domain: "Invalid URL", code: -1)
        }
        
        let fileManager = FileManager.default
        let documentsPath = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let destinationURL = documentsPath.appendingPathComponent("model.gguf")
        
        // Remove existing model
        if fileManager.fileExists(atPath: destinationURL.path) {
            try fileManager.removeItem(at: destinationURL)
        }
        
        let (tempURL, response) = try await URLSession.shared.download(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw NSError(domain: "Download failed", code: -1)
        }
        
        // Move to final destination
        try fileManager.moveItem(at: tempURL, to: destinationURL)
        print("Downloaded \(model.name) to \(destinationURL.path)")
    }
    
    func deleteModel(_ model: AIModel) {
        let fileManager = FileManager.default
        let documentsPath = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let modelURL = documentsPath.appendingPathComponent("model.gguf")
        
        do {
            if fileManager.fileExists(atPath: modelURL.path) {
                try fileManager.removeItem(at: modelURL)
            }
            
            var downloaded = userDefaults.array(forKey: downloadedKey) as? [String] ?? []
            downloaded.removeAll { $0 == model.id }
            userDefaults.set(downloaded, forKey: downloadedKey)
            
            if activeModelId == model.id {
                activeModelId = nil
                userDefaults.removeObject(forKey: activeKey)
            }
            
            updateModelStatus(downloaded: Set(downloaded))
            print("Model deleted: \(model.name)")
        } catch {
            print("Delete failed: \(error)")
        }
    }
    
    func selectModel(_ model: AIModel) {
        activeModelId = model.id
        userDefaults.set(model.id, forKey: activeKey)
        
        // Reinitialize engine
        Task {
            await InferenceViewModel.shared.initializeEngine()
        }
    }
    
    private func updateModelStatus(downloaded: Set<String>) {
        models = ModelLibrary.models.map { model in
            var updated = model
            if downloaded.contains(model.id) {
                updated.status = .downloaded
            } else if downloadingIds.contains(model.id) {
                updated.status = .downloading
            } else {
                updated.status = .available
            }
            return updated
        }
    }
}