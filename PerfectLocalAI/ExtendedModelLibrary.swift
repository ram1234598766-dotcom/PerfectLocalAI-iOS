//
//  ExtendedModelLibrary.swift
//  PerfectLocalAI
//
//  Comprehensive Model Library - 1B to 12B Parameters
//  Optimized for iOS devices with various RAM configurations
//

import Foundation

/// AI Model definition with metadata
struct AIModel: Identifiable, Hashable {
    let id: String
    let name: String
    let parameters: String
    let sizeGB: Double
    let quantization: String
    let downloadURL: String
    let huggingFaceRepo: String
    let filename: String
    let recommendedFor: [String]
    let minRAM: Int // in GB
    let performanceScore: Int // 1-100
    let qualityScore: Int // 1-100
    let speedScore: Int // 1-100
    let tags: [String]
    let description: String
    let isRecommended: Bool
    let isPopular: Bool
    let releaseDate: String
    let license: String
    
    init(
        id: String,
        name: String,
        parameters: String,
        sizeGB: Double,
        quantization: String = "Q4_K_M",
        downloadURL: String,
        huggingFaceRepo: String,
        filename: String,
        recommendedFor: [String],
        minRAM: Int,
        performanceScore: Int,
        qualityScore: Int,
        speedScore: Int,
        tags: [String],
        description: String,
        isRecommended: Bool = false,
        isPopular: Bool = false,
        releaseDate: String = "2024",
        license: String = "Apache 2.0 / MIT"
    ) {
        self.id = id
        self.name = name
        self.parameters = parameters
        self.sizeGB = sizeGB
        self.quantization = quantization
        self.downloadURL = downloadURL
        self.huggingFaceRepo = huggingFaceRepo
        self.filename = filename
        self.recommendedFor = recommendedFor
        self.minRAM = minRAM
        self.performanceScore = performanceScore
        self.qualityScore = qualityScore
        self.speedScore = speedScore
        self.tags = tags
        self.description = description
        self.isRecommended = isRecommended
        self.isPopular = isPopular
        self.releaseDate = releaseDate
        self.license = license
    }
}

/// Extended Model Library with 18 models from 1B to 12B parameters
enum ExtendedModelLibrary {
    
    static let models: [AIModel] = [
        
        // ═══════════════════════════════════════════════════════════════
        // TINY MODELS (1B - 2B) - For older devices, ultra-fast inference
        // ═══════════════════════════════════════════════════════════════
        
        AIModel(
            id: "tinyllama-1.1b",
            name: "TinyLlama 1.1B",
            parameters: "1.1B",
            sizeGB: 0.64,
            downloadURL: "https://huggingface.co/TheBloke/TinyLlama-1.1B-Chat-v1.0-GGUF/resolve/main/tinyllama-1.1b-chat-v1.0.Q4_K_M.gguf",
            huggingFaceRepo: "TheBloke/TinyLlama-1.1B-Chat-v1.0-GGUF",
            filename: "tinyllama-1.1b-chat-v1.0.Q4_K_M.gguf",
            recommendedFor: ["Old devices", "<3GB RAM", "Fast responses"],
            minRAM: 2,
            performanceScore: 85,
            qualityScore: 65,
            speedScore: 95,
            tags: ["tiny", "fast", "chat"],
            description: "Ultra-fast model for older devices. Perfect for basic chat.",
            isPopular: true
        ),
        
        AIModel(
            id: "qwen-1.5-1.8b",
            name: "Qwen 1.5 1.8B",
            parameters: "1.8B",
            sizeGB: 1.1,
            downloadURL: "https://huggingface.co/Qwen/Qwen1.5-1.8B-Chat-GGUF/resolve/main/qwen1.5-1.8b-chat-q4_k_m.gguf",
            huggingFaceRepo: "Qwen/Qwen1.5-1.8B-Chat-GGUF",
            filename: "qwen1.5-1.8b-chat-q4_k_m.gguf",
            recommendedFor: ["Budget devices", "Multilingual"],
            minRAM: 3,
            performanceScore: 80,
            qualityScore: 70,
            speedScore: 90,
            tags: ["tiny", "multilingual"],
            description: "Excellent multilingual support with fast inference."
        ),
        
        AIModel(
            id: "phi-1.5-1.3b",
            name: "Phi-1.5 1.3B",
            parameters: "1.3B",
            sizeGB: 0.85,
            downloadURL: "https://huggingface.co/TheBloke/phi-1_5-GGUF/resolve/main/phi-1_5.Q4_K_M.gguf",
            huggingFaceRepo: "TheBloke/phi-1_5-GGUF",
            filename: "phi-1_5.Q4_K_M.gguf",
            recommendedFor: ["Reasoning", "Math", "Logic"],
            minRAM: 2,
            performanceScore: 82,
            qualityScore: 72,
            speedScore: 92,
            tags: ["tiny", "reasoning", "math"],
            description: "Microsoft's reasoning-focused model."
        ),
        
        AIModel(
            id: "gemma-2b-it",
            name: "Gemma 2B Instruct",
            parameters: "2.0B",
            sizeGB: 1.2,
            downloadURL: "https://huggingface.co/google/gemma-2b-it-GGUF/resolve/main/gemma-2b-it-q4_k_m.gguf",
            huggingFaceRepo: "google/gemma-2b-it-GGUF",
            filename: "gemma-2b-it-q4_k_m.gguf",
            recommendedFor: ["Daily tasks", "Writing"],
            minRAM: 3,
            performanceScore: 78,
            qualityScore: 75,
            speedScore: 88,
            tags: ["small", "google"],
            description: "Google's lightweight model with excellent instruction following.",
            isRecommended: true
        ),
        
        // ═══════════════════════════════════════════════════════════════
        // SMALL MODELS (2B - 4B) - Best balance of speed and quality
        // ═══════════════════════════════════════════════════════════════
        
        AIModel(
            id: "phi-2-2.7b",
            name: "Phi-2 2.7B",
            parameters: "2.7B",
            sizeGB: 1.6,
            downloadURL: "https://huggingface.co/TheBloke/phi-2-GGUF/resolve/main/phi-2.Q4_K_M.gguf",
            huggingFaceRepo: "TheBloke/phi-2-GGUF",
            filename: "phi-2.Q4_K_M.gguf",
            recommendedFor: ["Math", "Logic", "Code"],
            minRAM: 3,
            performanceScore: 85,
            qualityScore: 78,
            speedScore: 85,
            tags: ["small", "reasoning", "code"],
            description: "Microsoft's powerful 2.7B model with exceptional reasoning.",
            isPopular: true
        ),
        
        AIModel(
            id: "gemma-2-2b-it",
            name: "Gemma 2 2B Instruct",
            parameters: "2.0B",
            sizeGB: 1.3,
            downloadURL: "https://huggingface.co/google/gemma-2-2b-it-GGUF/resolve/main/gemma-2-2b-it-q4_k_m.gguf",
            huggingFaceRepo: "google/gemma-2-2b-it-GGUF",
            filename: "gemma-2-2b-it-q4_k_m.gguf",
            recommendedFor: ["Writing", "Creative tasks"],
            minRAM: 3,
            performanceScore: 82,
            qualityScore: 80,
            speedScore: 86,
            tags: ["small", "google", "creative"],
            description: "Latest Gemma model with improved reasoning.",
            isRecommended: true
        ),
        
        AIModel(
            id: "phi-3-mini-3.8b",
            name: "Phi-3 Mini 3.8B ⭐",
            parameters: "3.8B",
            sizeGB: 2.3,
            downloadURL: "https://huggingface.co/microsoft/Phi-3-mini-4k-instruct-gguf/resolve/main/Phi-3-mini-4k-instruct-q4.gguf",
            huggingFaceRepo: "microsoft/Phi-3-mini-4k-instruct-gguf",
            filename: "Phi-3-mini-4k-instruct-q4.gguf",
            recommendedFor: ["All-purpose", "Coding", "Daily use"],
            minRAM: 4,
            performanceScore: 90,
            qualityScore: 85,
            speedScore: 80,
            tags: ["small", "all-rounder", "code"],
            description: "Best overall model for most devices. Exceptional performance.",
            isRecommended: true,
            isPopular: true
        ),
        
        AIModel(
            id: "mistral-7b-instruct",
            name: "Mistral 7B Instruct",
            parameters: "7.0B",
            sizeGB: 4.1,
            downloadURL: "https://huggingface.co/TheBloke/Mistral-7B-Instruct-v0.2-GGUF/resolve/main/mistral-7b-instruct-v0.2.Q4_K_M.gguf",
            huggingFaceRepo: "TheBloke/Mistral-7B-Instruct-v0.2-GGUF",
            filename: "mistral-7b-instruct-v0.2.Q4_K_M.gguf",
            recommendedFor: ["Advanced tasks", "Writing"],
            minRAM: 6,
            performanceScore: 92,
            qualityScore: 90,
            speedScore: 70,
            tags: ["medium", "writing", "advanced"],
            description: "Powerful 7B model with exceptional writing capabilities."
        ),
        
        // ═══════════════════════════════════════════════════════════════
        // MEDIUM MODELS (4B - 8B) - Maximum quality for high-end devices
        // ═══════════════════════════════════════════════════════════════
        
        AIModel(
            id: "qwen-1.5-4b",
            name: "Qwen 1.5 4B",
            parameters: "4.0B",
            sizeGB: 2.4,
            downloadURL: "https://huggingface.co/Qwen/Qwen1.5-4B-Chat-GGUF/resolve/main/qwen1.5-4b-chat-q4_k_m.gguf",
            huggingFaceRepo: "Qwen/Qwen1.5-4B-Chat-GGUF",
            filename: "qwen1.5-4b-chat-q4_k_m.gguf",
            recommendedFor: ["Multilingual", "Code"],
            minRAM: 4,
            performanceScore: 86,
            qualityScore: 82,
            speedScore: 78,
            tags: ["medium", "multilingual"],
            description: "Balanced multilingual model with strong coding capabilities."
        ),
        
        AIModel(
            id: "phi-3-small-3.8b",
            name: "Phi-3 Small 3.8B",
            parameters: "3.8B",
            sizeGB: 2.4,
            downloadURL: "https://huggingface.co/microsoft/Phi-3-small-8k-instruct-gguf/resolve/main/Phi-3-small-8k-instruct-q4.gguf",
            huggingFaceRepo: "microsoft/Phi-3-small-8k-instruct-gguf",
            filename: "Phi-3-small-8k-instruct-q4.gguf",
            recommendedFor: ["Long context", "Documents"],
            minRAM: 4,
            performanceScore: 88,
            qualityScore: 84,
            speedScore: 79,
            tags: ["medium", "long-context"],
            description: "Extended 8K context for document analysis."
        ),
        
        AIModel(
            id: "gemma-2-4b-it",
            name: "Gemma 2 4B Instruct",
            parameters: "4.0B",
            sizeGB: 2.6,
            downloadURL: "https://huggingface.co/google/gemma-2-4b-it-GGUF/resolve/main/gemma-2-4b-it-q4_k_m.gguf",
            huggingFaceRepo: "google/gemma-2-4b-it-GGUF",
            filename: "gemma-2-4b-it-q4_k_m.gguf",
            recommendedFor: ["Writing", "Creative"],
            minRAM: 4,
            performanceScore: 89,
            qualityScore: 86,
            speedScore: 76,
            tags: ["medium", "creative"],
            description: "Google's latest 4B model with excellent creativity."
        ),
        
        AIModel(
            id: "llama-3-8b-instruct",
            name: "Llama 3 8B Instruct",
            parameters: "8.0B",
            sizeGB: 4.7,
            downloadURL: "https://huggingface.co/lmstudio-community/Meta-Llama-3-8B-Instruct-GGUF/resolve/main/Meta-Llama-3-8B-Instruct-Q4_K_M.gguf",
            huggingFaceRepo: "lmstudio-community/Meta-Llama-3-8B-Instruct-GGUF",
            filename: "Meta-Llama-3-8B-Instruct-Q4_K_M.gguf",
            recommendedFor: ["Premium devices", "Best quality"],
            minRAM: 6,
            performanceScore: 95,
            qualityScore: 93,
            speedScore: 68,
            tags: ["medium", "premium"],
            description: "Meta's flagship 8B model. Top-tier performance.",
            isRecommended: true
        ),
        
        AIModel(
            id: "mistral-nemo-12b",
            name: "Mistral NeMo 12B",
            parameters: "12B",
            sizeGB: 6.8,
            downloadURL: "https://huggingface.co/mistralai/Mistral-Nemo-Instruct-2407-GGUF/resolve/main/Mistral-Nemo-Instruct-2407-Q4_K_M.gguf",
            huggingFaceRepo: "mistralai/Mistral-Nemo-Instruct-2407-GGUF",
            filename: "Mistral-Nemo-Instruct-2407-Q4_K_M.gguf",
            recommendedFor: ["High-end tablets", "Professional"],
            minRAM: 8,
            performanceScore: 96,
            qualityScore: 95,
            speedScore: 60,
            tags: ["large", "professional"],
            description: "Powerful 12B model for professional tasks."
        ),
        
        // ═══════════════════════════════════════════════════════════════
        // SPECIAL PURPOSE MODELS
        // ═══════════════════════════════════════════════════════════════
        
        AIModel(
            id: "starling-lm-7b",
            name: "Starling LM 7B",
            parameters: "7.0B",
            sizeGB: 4.2,
            downloadURL: "https://huggingface.co/TheBloke/Starling-LM-7B-alpha-GGUF/resolve/main/starling-lm-7b-alpha.Q4_K_M.gguf",
            huggingFaceRepo: "TheBloke/Starling-LM-7B-alpha-GGUF",
            filename: "starling-lm-7b-alpha.Q4_K_M.gguf",
            recommendedFor: ["RLHFoptimized", "Helpful"],
            minRAM: 6,
            performanceScore: 91,
            qualityScore: 89,
            speedScore: 71,
            tags: ["medium", "rlhf"],
            description: "RLHF-optimized for helpfulness and safety."
        ),
        
        AIModel(
            id: "openhermes-2.5-7b",
            name: "OpenHermes 2.5 7B",
            parameters: "7.0B",
            sizeGB: 4.1,
            downloadURL: "https://huggingface.co/TheBloke/OpenHermes-2.5-Mistral-7B-GGUF/resolve/main/openhermes-2.5-mistral-7b.Q4_K_M.gguf",
            huggingFaceRepo: "TheBloke/OpenHermes-2.5-Mistral-7B-GGUF",
            filename: "openhermes-2.5-mistral-7b.Q4_K_M.gguf",
            recommendedFor: ["Chat", "Creative writing"],
            minRAM: 6,
            performanceScore: 90,
            qualityScore: 88,
            speedScore: 72,
            tags: ["medium", "creative"],
            description: "Fine-tuned for engaging conversations."
        ),
        
        AIModel(
            id: "stablelm-2-1.6b",
            name: "StableLM 2 1.6B",
            parameters: "1.6B",
            sizeGB: 0.95,
            downloadURL: "https://huggingface.co/stabilityai/stablelm-2-zephyr-1.6b-GGUF/resolve/main/stablelm-2-zephyr-1.6b-q4_k_m.gguf",
            huggingFaceRepo: "stabilityai/stablelm-2-zephyr-1.6b-GGUF",
            filename: "stablelm-2-zephyr-1.6b-q4_k_m.gguf",
            recommendedFor: ["Ultra-fast", "Very old devices"],
            minRAM: 2,
            performanceScore: 78,
            qualityScore: 68,
            speedScore: 94,
            tags: ["tiny", "ultra-fast"],
            description: "Ultra-lightweight for very old devices."
        ),
        
        AIModel(
            id: "solar-10.7b",
            name: "SOLAR 10.7B",
            parameters: "10.7B",
            sizeGB: 6.2,
            downloadURL: "https://huggingface.co/upstage/SOLAR-10.7B-Instruct-v1.0-GGUF/resolve/main/solar-10.7b-instruct-v1.0.Q4_K_M.gguf",
            huggingFaceRepo: "upstage/SOLAR-10.7B-Instruct-v1.0-GGUF",
            filename: "solar-10.7b-instruct-v1.0.Q4_K_M.gguf",
            recommendedFor: ["Premium", "Complex reasoning"],
            minRAM: 8,
            performanceScore: 94,
            qualityScore: 92,
            speedScore: 62,
            tags: ["large", "reasoning"],
            description: "Powerful 10.7B model for complex reasoning."
        )
    ]
    
    /// Get recommended model based on device RAM
    static func recommendedModel(forRAM ramGB: Int) -> AIModel? {
        switch ramGB {
        case ..<3:
            return models.first { $0.id == "tinyllama-1.1b" }
        case 3:
            return models.first { $0.id == "phi-2-2.7b" }
        case 4:
            return models.first { $0.id == "phi-3-mini-3.8b" }
        default:
            return models.first { $0.id == "llama-3-8b-instruct" }
        }
    }
    
    /// Filter models by category
    static func modelsByCategory(_ category: String) -> [AIModel] {
        switch category {
        case "tiny":
            return models.filter { $0.parameters.contains("1.") || $0.parameters.contains("1B") || $0.parameters.contains("2B") }
        case "small":
            return models.filter { $0.parameters.contains("2.") || $0.parameters.contains("3.") || $0.parameters.contains("4B") }
        case "medium":
            return models.filter { $0.parameters.contains("7") || $0.parameters.contains("8") || $0.parameters.contains("10") || $0.parameters.contains("12") }
        case "recommended":
            return models.filter { $0.isRecommended }
        case "popular":
            return models.filter { $0.isPopular }
        case "coding":
            return models.filter { $0.tags.contains("code") }
        case "multilingual":
            return models.filter { $0.tags.contains("multilingual") }
        default:
            return models
        }
    }
    
    /// Get model by ID
    static func modelByID(_ id: String) -> AIModel? {
        return models.first { $0.id == id }
    }
    
    /// Search models by keyword
    static func searchModels(query: String) -> [AIModel] {
        let lowerQuery = query.lowercased()
        return models.filter { model in
            model.name.lowercased().contains(lowerQuery) ||
            model.description.lowercased().contains(lowerQuery) ||
            model.tags.contains { $0.lowercased().contains(lowerQuery) }
        }
    }
    
    /// Total model count
    static var modelCount: Int {
        return models.count
    }
    
    /// Models sorted by performance
    static func modelsByPerformance(descending: Bool = true) -> [AIModel] {
        return models.sorted { descending ? $0.performanceScore > $1.performanceScore : $0.performanceScore < $1.performanceScore }
    }
}