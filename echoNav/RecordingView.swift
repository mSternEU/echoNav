//
//  ContentView.swift
//  echoNav
//
//  Created by user286705 on 11/14/25.
//


import SwiftUI

struct RecordingView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Image(systemName: "record.circle.fill")
                        .font(.system(size: 80))
                        .foregroundStyle(.red)
                    
                    Text("Recording View")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("This is a placeholder for the Recording tab content")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
            }
            .navigationTitle("Recording")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    RecordingView()
}