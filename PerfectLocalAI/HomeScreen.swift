//
//  HomeScreen.swift
//  PerfectLocalAI
//

import SwiftUI

struct HomeScreen: View {
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [Color.blue.opacity(0.3), Color.purple.opacity(0.3)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Image(systemName: "cpu")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 100, height: 100)
                    .foregroundColor(.blue)
                
                Text("Perfect Local AI")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Multi-Model Power. Adaptive Intelligence.")
                    .font(.title3)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Model Library")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Select specialized LLMs for coding, general reasoning, or math.")
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(Color.secondary.opacity(0.1))
                .cornerRadius(20)
                
                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    HomeScreen()
}