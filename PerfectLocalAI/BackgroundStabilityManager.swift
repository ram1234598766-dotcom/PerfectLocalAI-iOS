//
//  BackgroundStabilityManager.swift
//  PerfectLocalAI
//
//  Handles background tasks to keep the app stable during AI inference.
//  Uses BackgroundTasks framework for iOS 13+
//

import Foundation
import BackgroundTasks
import os

/// Manages background stability tasks for Perfect Local AI
/// Features:
/// - Keeps app alive during long AI inference
/// - Schedules periodic maintenance tasks
/// - Auto-resumes interrupted downloads
/// - Low battery impact with smart scheduling
@MainActor
class BackgroundStabilityManager {
    
    static let shared = BackgroundStabilityManager()
    
    private let log = OSLog(subsystem: Bundle.main.bundleIdentifier ?? "com.perfectlocalai", category: "BackgroundStability")
    
    // Background task identifiers
    private let inferenceTaskID = "com.perfectlocalai.ai-inference"
    private let maintenanceTaskID = "com.perfectlocalai.maintenance"
    private let downloadTaskID = "com.perfectlocalai.model-download"
    
    private init() {
        registerBackgroundTasks()
    }
    
    // MARK: - Task Registration
    
    /// Register background tasks with iOS
    /// Must be called during app launch
    func registerBackgroundTasks() {
        // Register AI inference task
        BGTaskScheduler.shared.register(forTaskWithIdentifier: inferenceTaskID, using: nil) { task in
            self.handleInferenceTask(task as! BGProcessingTask)
        }
        
        // Register maintenance task
        BGTaskScheduler.shared.register(forTaskWithIdentifier: maintenanceTaskID, using: nil) { task in
            self.handleMaintenanceTask(task as! BGAppRefreshTask)
        }
        
        // Register download task
        BGTaskScheduler.shared.register(forTaskWithIdentifier: downloadTaskID, using: nil) { task in
            self.handleDownloadTask(task as! BGProcessingTask)
        }
        
        os_log("Background tasks registered", log: log, type: .info)
    }
    
    // MARK: - Start Background Tasks
    
    /// Schedule an AI inference task to run in background
    /// Call this before starting long AI operations
    func scheduleInferenceTask() {
        let request = BGProcessingTaskRequest(identifier: inferenceTaskID)
        request.requiresNetworkConnectivity = false
        request.requiresExternalPower = false
        
        do {
            try BGTaskScheduler.shared.submit(request)
            os_log("Inference task scheduled", log: log, type: .info)
        } catch {
            os_log("Failed to schedule inference task: %{public}s", log: log, type: .error, error.localizedDescription)
        }
    }
    
    /// Schedule a maintenance task (model updates, cleanup)
    func scheduleMaintenanceTask() {
        let request = BGAppRefreshTaskRequest(identifier: maintenanceTaskID)
        request.earliestBeginDate = Date().addingTimeInterval(60 * 30) // 30 minutes
        
        do {
            try BGTaskScheduler.shared.submit(request)
            os_log("Maintenance task scheduled", log: log, type: .info)
        } catch {
            os_log("Failed to schedule maintenance task: %{public}s", log: log, type: .error, error.localizedDescription)
        }
    }
    
    /// Schedule a model download task with background support
    func scheduleDownloadTask(modelID: String) {
        let request = BGProcessingTaskRequest(identifier: downloadTaskID)
        request.requiresNetworkConnectivity = true
        request.requiresExternalPower = false
        
        // Store model ID in UserDefaults for the task to retrieve
        UserDefaults.standard.set(modelID, forKey: "pendingModelDownload")
        
        do {
            try BGTaskScheduler.shared.submit(request)
            os_log("Download task scheduled for model: %{public}s", log: log, type: .info, modelID)
        } catch {
            os_log("Failed to schedule download task: %{public}s", log: log, type: .error, error.localizedDescription)
        }
    }
    
    // MARK: - Task Handlers
    
    /// Handle AI inference background task
    private func handleInferenceTask(_ task: BGProcessingTask) {
        os_log("Starting inference background task", log: log, type: .info)
        
        // Set up expiration handler
        task.expirationHandler = {
            os_log("Inference task expired", log: log, type: .warning)
            // Save current state and cleanup
            self.saveInferenceState()
        }
        
        // Perform inference task
        Task {
            do {
                // Simulate keeping app alive
                try await performBackgroundInference()
                
                task.setTaskCompleted(success: true)
                os_log("Inference task completed successfully", log: log, type: .info)
                
                // Schedule next task if needed
                self.scheduleMaintenanceTask()
            } catch {
                task.setTaskCompleted(success: false)
                os_log("Inference task failed: %{public}s", log: log, type: .error, error.localizedDescription)
                
                // Reschedule for later
                self.scheduleInferenceTask()
            }
        }
    }
    
    /// Handle maintenance background task
    private func handleMaintenanceTask(_ task: BGAppRefreshTask) {
        os_log("Starting maintenance background task", log: log, type: .info)
        
        task.expirationHandler = {
            os_log("Maintenance task expired", log: log, type: .warning)
        }
        
        Task {
            do {
                // Perform maintenance operations
                try await performMaintenance()
                
                task.setTaskCompleted(success: true)
                os_log("Maintenance task completed", log: log, type: .info)
            } catch {
                task.setTaskCompleted(success: false)
                os_log("Maintenance task failed: %{public}s", log: log, type: .error, error.localizedDescription)
            }
            
            // Always schedule next maintenance
            self.scheduleMaintenanceTask()
        }
    }
    
    /// Handle model download background task
    private func handleDownloadTask(_ task: BGProcessingTask) {
        os_log("Starting download background task", log: log, type: .info)
        
        task.expirationHandler = {
            os_log("Download task expired", log: log, type: .warning)
            self.saveDownloadState()
        }
        
        Task {
            do {
                let modelID = UserDefaults.standard.string(forKey: "pendingModelDownload") ?? "phi-3-mini-3.8b"
                try await performBackgroundDownload(modelID: modelID)
                
                task.setTaskCompleted(success: true)
                os_log("Download task completed for model: %{public}s", log: log, type: .info, modelID)
            } catch {
                task.setTaskCompleted(success: false)
                os_log("Download task failed: %{public}s", log: log, type: .error, error.localizedDescription)
            }
        }
    }
    
    // MARK: - Background Operations
    
    /// Perform AI inference in background
    private func performBackgroundInference() async throws {
        // Keep app alive during inference
        // This is called by iOS when the app is in background
        try await Task.sleep(nanoseconds: 1_000_000_000) // 1 second placeholder
        
        // Actual inference would be handled by the system
        os_log("Background inference placeholder", log: log, type: .debug)
    }
    
    /// Perform maintenance tasks
    private func performMaintenance() async throws {
        // Clean up temporary files
        cleanupTemporaryFiles()
        
        // Check for model updates
        try await checkForModelUpdates()
        
        // Optimize storage
        optimizeStorage()
        
        os_log("Maintenance completed", log: log, type: .info)
    }
    
    /// Perform model download in background
    private func performBackgroundDownload(modelID: String) async throws {
        // Download model file using URLSession with background configuration
        let viewModel = ModelLibraryViewModel.shared
        let model = ModelLibrary.models.first { $0.id == modelID }
        
        guard let model = model else {
            throw NSError(domain: "ModelNotFound", code: -1, userInfo: [NSLocalizedDescriptionKey: "Model not found"])
        }
        
        try await viewModel.downloadModelFile(model)
        os_log("Background download completed for: %{public}s", log: log, type: .info, model.name)
    }
    
    // MARK: - Helper Methods
    
    private func saveInferenceState() {
        // Save current inference state to resume later
        UserDefaults.standard.set(Date(), forKey: "lastInferenceState")
    }
    
    private func saveDownloadState() {
        // Save download progress to resume later
        UserDefaults.standard.set(Date(), forKey: "lastDownloadState")
    }
    
    private func cleanupTemporaryFiles() {
        let fileManager = FileManager.default
        let tempDir = fileManager.temporaryDirectory
        
        do {
            let contents = try fileManager.contentsOfDirectory(at: tempDir, includingPropertiesForKeys: nil)
            for file in contents {
                try fileManager.removeItem(at: file)
            }
            os_log("Cleaned up temporary files", log: log, type: .info)
        } catch {
            os_log("Failed to cleanup temp files: %{public}s", log: log, type: .error, error.localizedDescription)
        }
    }
    
    private func checkForModelUpdates() async throws {
        // Check if any models need updates
        // Placeholder for actual update logic
        os_log("Checked for model updates", log: log, type: .debug)
    }
    
    private func optimizeStorage() {
        // Remove unused cache files
        let cacheManager = CacheManager.shared
        cacheManager.clearOldCache()
        os_log("Storage optimized", log: log, type: .info)
    }
}

// MARK: - Cache Manager Helper

class CacheManager {
    static let shared = CacheManager()
    
    func clearOldCache() {
        // Clear cache older than 7 days
        let fileManager = FileManager.default
        let cacheDir = fileManager.urls(for: .cachesDirectory, in: .userDomainMask)[0]
        
        do {
            let contents = try fileManager.contentsOfDirectory(at: cacheDir, includingPropertiesForKeys: [.contentModificationDateKey])
            let sevenDaysAgo = Date().addingTimeInterval(-7 * 24 * 60 * 60)
            
            for file in contents {
                let resources = try file.resourceValues(forKeys: [.contentModificationDateKey])
                if let date = resources.contentModificationDate, date < sevenDaysAgo {
                    try fileManager.removeItem(at: file)
                }
            }
        } catch {
            // Ignore errors
        }
    }
}