//
//  InferenceViewModel.swift
//  PerfectLocalAI
//
//  Handles AI inference using llama.cpp
//

import Foundation
import Combine

@MainActor
class InferenceViewModel: ObservableObject {
    static let shared = InferenceViewModel()
    
    @Published var uiState: ChatUiState = .initial
    @Published var isLocalMode: Bool = true
    @Published var isLoading: Bool = false
    
    private var llmEngine: LLMEngine?
    private var isMockMode: Bool = false
    private var cancellables = Set<AnyCancellable>()
    
    private init() {
        initializeEngine()
    }
    
    func initializeEngine() {
        // Check if model exists
        let modelPath = getModelPath()
        
        if modelPath == nil {
            isMockMode = true
            uiState = .ready
            return
        }
        
        // Initialize llama.cpp engine
        do {
            llmEngine = try LLMEngine(modelPath: modelPath!)
            isMockMode = false
            uiState = .ready
            print("Engine initialized successfully")
        } catch {
            print("Failed to initialize engine: \(error)")
            isMockMode = true
            uiState = .ready
        }
    }
    
    func getModelPath() -> String? {
        let fileManager = FileManager.default
        let documentsPath = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let modelURL = documentsPath.appendingPathComponent("model.gguf")
        
        if fileManager.fileExists(atPath: modelURL.path) {
            return modelURL.path
        }
        
        return nil
    }
    
    func sendMessage(_ prompt: String, useWebSearch: Bool = false) {
        uiState = .loading(prompt)
        isLoading = true
        
        Task {
            do {
                var finalPrompt = prompt
                
                if useWebSearch {
                    // TODO: Implement web search
                    finalPrompt = prompt
                }
                
                if isMockMode {
                    try await Task.sleep(nanoseconds: 1_500_000_000)
                    let mockResponse = getMockResponse(for: prompt)
                    uiState = .success(prompt: prompt, response: mockResponse)
                    isLoading = false
                    return
                }
                
                guard let engine = llmEngine else {
                    uiState = .error("Engine not ready")
                    isLoading = false
                    return
                }
                
                let response = try engine.generateResponse(prompt: finalPrompt)
                uiState = .success(prompt: prompt, response: response)
                isLoading = false
                
            } catch {
                uiState = .error("Inference failed: \(error.localizedDescription)")
                isLoading = false
            }
        }
    }
    
    func getMockResponse(for prompt: String) -> String {
        if prompt.localizedCaseInsensitiveContains("code") || 
           prompt.localizedCaseInsensitiveContains("function") {
            return """
            ```swift
            func example() {
                print("Mock response - model file not found")
            }
            ```
            
            Note: No model file was found. Please download a model from the Library tab.
            """
        } else if prompt.localizedCaseInsensitiveContains("help") {
            return """
            I'm in MOCK MODE because no model file was found.
            
            To enable real AI:
            1. Go to Library tab
            2. Download Phi-3 Mini (3.8B) or TinyLlama (1.1B)
            3. Select the model
            4. Try again!
            """
        } else {
            return "MOCK MODE: I'm responding without a real AI model. Download a model from the Library to get real AI responses. Recommended: Phi-3 Mini (3.8B) for best results on your iPhone/iPad."
        }
    }
    
    func setMode(local: Bool) {
        isLocalMode = local
    }
}

enum ChatUiState: Equatable {
    case initial
    case ready
    case loading(String)
    case success(prompt: String, response: String)
    case error(String)
}