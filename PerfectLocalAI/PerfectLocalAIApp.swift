//
//  PerfectLocalAIApp.swift
//  PerfectLocalAI
//
//  App Entry Point with Background Stability Support
//

import SwiftUI
import BackgroundTasks

@main
struct PerfectLocalAIApp: App {
    @StateObject private var modelLibraryVM = ModelLibraryViewModel.shared
    @StateObject private var inferenceVM = InferenceViewModel.shared
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(modelLibraryVM)
                .environmentObject(inferenceVM)
                .onAppear {
                    // Initialize background stability on app launch
                    BackgroundStabilityManager.shared.registerBackgroundTasks()
                    
                    // Schedule initial maintenance task
                    BackgroundStabilityManager.shared.scheduleMaintenanceTask()
                }
        }
    }
}

// MARK: - App Delegate for Background Tasks

class AppDelegate: NSObject, UIApplicationDelegate {
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        // Register for background notifications
        registerForNotifications()
        
        // Configure background modes
        application.setMinimumBackgroundFetchInterval(UIApplication.backgroundFetchIntervalMinimum)
        
        return true
    }
    
    func application(_ application: UIApplication, performFetchWithCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
        // Handle background fetch
        Task {
            do {
                try await BackgroundStabilityManager.shared.performMaintenance()
                completionHandler(.newData)
            } catch {
                completionHandler(.failed)
            }
        }
    }
    
    private func registerForNotifications() {
        // Request notification permissions for stability service
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            if granted {
                print("Notification permissions granted")
            } else if let error = error {
                print("Notification permission error: \(error.localizedDescription)")
            }
        }
    }
}