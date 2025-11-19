//
//  ContentView.swift
//  echoNav
//
//  Created by user286705 on 11/14/25.
//

import SwiftUI

struct ViewTab: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Image(systemName: "eye.fill")
                        .font(.system(size: 80))
                        .foregroundStyle(.purple)
                    
                    Text("View Tab")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("This is a placeholder for the View tab content")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
            }
            .navigationTitle("View")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    ViewTab()
}