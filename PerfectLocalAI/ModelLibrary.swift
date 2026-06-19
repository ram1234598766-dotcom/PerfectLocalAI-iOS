//
//  ModelLibrary.swift
//  PerfectLocalAI
//
//  AI Models Configuration - Same as Android
//

import Foundation

struct AIModel: Identifiable, Codable {
    let id: String
    let name: String
    let category: String
    let sizeMb: Int
    let description: String
    let parameters: String
    let modelUrl: String
    var status: ModelStatus = .available
    var downloadProgress: Float = 0.0
}

enum ModelStatus: Codable {
    case available
    case downloading
    case downloaded
}

enum ModelSize {
    case small // 1-2B
    case medium // 3-4B
    case large // 7B+
    
    var displayName: String {
        switch self {
        case .small: return "1-2B"
        case .medium: return "3-4B"
        case .large: return "7B+"
        }
    }
}

struct ModelLibrary {
    static let models: [AIModel] = [
        AIModel(
            id: "phi-3-mini-3.8b",
            name: "Phi-3 Mini (3.8B)",
            category: "General",
            sizeMb: 2300,
            parameters: "3.8B",
            description: "Microsoft's efficient 3.8B model. Excellent for reasoning, coding, and general tasks. Optimized for mobile devices.",
            modelUrl: "https://huggingface.co/microsoft/phi-3-mini-4k-instruct-gguf/resolve/main/Phi-3-mini-4k-instruct-q4.gguf"
        ),
        AIModel(
            id: "gemma-2b-coding",
            name: "Gemma 2B (Coding)",
            category: "Coding",
            sizeMb: 1200,
            parameters: "2B",
            description: "Specialized for Swift and Python development.",
            modelUrl: "https://huggingface.co/google/gemma-2b-it-gguf/resolve/main/gemma-2b-it-q4_km.gguf"
        ),
        AIModel(
            id: "gemma-2b-general",
            name: "Gemma 2B (General)",
            category: "General",
            sizeMb: 1100,
            parameters: "2B",
            description: "Well-balanced for daily assistant tasks.",
            modelUrl: "https://huggingface.co/google/gemma-2b-it-gguf/resolve/main/gemma-2b-it-q4_km.gguf"
        ),
        AIModel(
            id: "phi-2-math",
            name: "Phi-2 (Reasoning)",
            category: "Logic",
            sizeMb: 1300,
            parameters: "2.7B",
            description: "Optimized for mathematical and logical reasoning.",
            modelUrl: "https://huggingface.co/microsoft/phi-2-gguf/resolve/main/phi-2.Q4_K_M.gguf"
        ),
        AIModel(
            id: "tinyllama-1.1b",
            name: "TinyLlama (1.1B)",
            category: "General",
            sizeMb: 640,
            parameters: "1.1B",
            description: "Ultra-lightweight model for quick responses. Perfect for older devices.",
            modelUrl: "https://huggingface.co/TinyLlama/TinyLlama-1.1B-Chat-v1.0-GGUF/resolve/main/tinyllama-1.1b-chat-v1.0.Q4_K_M.gguf"
        )
    ]
    
    static func getRecommendedModel(ramGb: Float) -> AIModel? {
        if ramGb < 4.0 {
            return models.first { $0.id == "tinyllama-1.1b" }
        } else {
            return models.first { $0.id == "phi-3-mini-3.8b" }
        }
    }
}