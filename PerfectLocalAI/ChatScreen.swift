//
//  ChatScreen.swift
//  PerfectLocalAI
//

import SwiftUI

struct ChatScreen: View {
    @EnvironmentObject var viewModel: InferenceViewModel
    @State private var inputText = ""
    @State private var messages: [ChatMessage] = []
    @State private var useWebSearch = false
    
    var body: some View {
        NavigationView {
            VStack {
                // Header
                HStack {
                    VStack(alignment: .leading) {
                        Text("Hybrid AI Assistant")
                            .font(.title2)
                            .fontWeight(.bold)
                        Text(useWebSearch ? "Learning Mode Active" : "Standard Mode")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    Toggle("", isOn: $useWebSearch)
                        .labelsHidden()
                }
                .padding()
                
                Divider()
                
                // Messages
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(messages) { message in
                                ChatBubble(message: message)
                            }
                            
                            if viewModel.isLoading {
                                HStack {
                                    ProgressView()
                                        .scaleEffect(0.8)
                                    Text("Thinking...")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                .padding()
                                .id("loading")
                            }
                        }
                        .padding()
                    }
                    .onChange(of: viewModel.uiState) { oldValue, newValue in
                        if case .success(_, let response) = newValue {
                            messages.append(ChatMessage(text: response, isUser: false))
                            proxy.scrollTo("loading", anchor: .bottom)
                        } else if case .error(let message) = newValue {
                            messages.append(ChatMessage(text: "Error: \(message)", isUser: false))
                        }
                    }
                }
                
                Divider()
                
                // Input field
                HStack(spacing: 8) {
                    TextField("Ask anything...", text: $inputText)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .disabled(viewModel.isLoading)
                    
                    Button(action: sendMessage) {
                        Image(systemName: "paperplane")
                            .font(.system(size: 20))
                            .foregroundColor(.white)
                            .padding(12)
                            .background(inputText.trimmingCharacters(in: .whitespaces).isEmpty ? Color.gray : Color.blue)
                            .cornerRadius(25)
                    }
                    .disabled(viewModel.isLoading || inputText.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                .padding()
                .padding(.bottom, 20)
            }
            .navigationTitle("Chat")
        }
    }
    
    private func sendMessage() {
        let trimmed = inputText.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        
        messages.append(ChatMessage(text: trimmed, isUser: true))
        viewModel.sendMessage(trimmed, useWebSearch: useWebSearch)
        inputText = ""
    }
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
}

struct ChatBubble: View {
    let message: ChatMessage
    
    var body: some View {
        HStack {
            if message.isUser {
                Spacer()
                Text(message.text)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(20, corners: [.topLeft, .topRight, .bottomLeft])
            } else {
                Text(message.text)
                    .padding()
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(20, corners: [.topLeft, .topRight, .bottomRight])
                Spacer()
            }
        }
    }
}

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

#Preview {
    ChatScreen()
        .environmentObject(InferenceViewModel.shared)
}