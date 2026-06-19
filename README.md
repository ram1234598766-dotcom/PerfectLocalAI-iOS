# Perfect Local AI - iOS 🍎

[![Build](https://img.shields.io/badge/build-passing-brightgreen)]()
[![Platform](https://img.shields.io/badge/platform-iOS%2016%2B-blue)]()
[![Swift](https://img.shields.io/badge/Swift-5.9-orange)]()
[![License](https://img.shields.io/badge/License-MIT-green)]()

**Offline-first AI assistant for iPhone & iPad with on-device LLM inference.**

## ✨ Features

- 🚀 **18 AI Models (1B-12B)** - From TinyLlama 1.1B to Mistral NeMo 12B
- ⭐ **1B to 12B Parameters** - Tiny (1-2B), Small (2-4B), Medium (4-8B), Large (10-12B)
- 📱 **Universal App** - Native support for iPhone & iPad
- 🔒 **100% Offline** - No internet required after model download
- ⚡ **Fast Inference** - llama.cpp engine optimized for Apple Neural Engine
- 📊 **Real-time Progress** - Live download progress tracking
- 🎯 **Smart Recommendations** - Suggests best model based on your device
- 🎨 **SwiftUI** - Beautiful native UI with iOS design patterns
- 🔄 **Background Downloads** - Download models even with app in background
- 🛡️ **Background Stability** - Keeps app running during long AI tasks

## 📥 Installation

### Option 1: TestFlight (Recommended)
1. Join TestFlight beta
2. Install TestFlight app
3. Install Perfect Local AI

### Option 2: Build from Source
```bash
git clone https://github.com/ram1234598766-dotcom/PerfectLocalAI-iOS.git
cd PerfectLocalAI-iOS
```
1. Open `PerfectLocalAI.xcodeproj` in Xcode 15+
2. Add llama.cpp package (see below)
3. Build & Run (⌘R)

## 🤖 Available Models

### Quick Picks:
- **⭐ Best Overall**: Phi-3 Mini 3.8B (4GB+ RAM)
- **💰 Best Budget**: Phi-2 2.7B (3GB RAM)
- **🚀 Best Premium**: Llama 3 8B (6GB+ RAM)
- **⚡ Fastest**: TinyLlama 1.1B (2GB RAM)

**Full library includes 18 models from 1.1B to 12B parameters!**

| Category | Models | Size Range | Best For |
|----------|--------|------------|----------|
| 🔹 Tiny (1-2B) | 5 models | 0.64-1.2 GB | Old devices, speed |
| 🔸 Small (2-4B) ⭐ | 4 models | 1.3-2.6 GB | Best balance |
| 🔶 Medium (4-8B) | 7 models | 2.4-4.7 GB | High quality |
| 🔺 Large (10-12B) | 2 models | 6.2-6.8 GB | Premium devices |

📚 **See complete list**: [Model Library Guide](../MODEL-LIBRARY-GUIDE.md)

## 🏃 Quick Start

1. **Install** the app
2. **Open** → Go to **Library** tab
3. **Download** Phi-3 Mini (recommended)
4. **Select** the model
5. **Start chatting!** No internet required

## 🛠️ Tech Stack

- **Language**: Swift 5.9
- **UI**: SwiftUI
- **AI Engine**: llama.cpp
- **Architecture**: MVVM
- **Async**: Swift Concurrency

## 🔧 Development

### Prerequisites
- macOS 14.0+
- Xcode 15.0+
- iOS 16.0+ deployment target

### Setup llama.cpp
1. File → Add Packages
2. URL: `https://github.com/ggerganov/llama.cpp.git`
3. Version: `0.4.0` or latest

## 📱 Device Compatibility

| Device | RAM | Recommended Model |
|--------|-----|-------------------|
| iPhone 14-15 | 6GB | Phi-3 Mini |
| iPhone 12-13 | 4GB | Phi-3 Mini |
| iPhone SE | 3GB | TinyLlama |
| iPad Pro | 8GB+ | Phi-3 Mini |
| iPad Air | 4-8GB | Phi-3 Mini |

## 📝 License

MIT License - see [LICENSE](LICENSE) file.

## 🙏 Acknowledgments

- Microsoft Phi-3, Google Gemma, llama.cpp, TinyLlama, Hugging Face

---

<div align="center">

**Made with ❤️ for iOS**

⭐ Star this repo!

</div>