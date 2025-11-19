//
//  ContentView.swift
//  echoNav
//
//  Created by user286705 on 11/14/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Image(systemName: "house.fill")
                        .font(.system(size: 80))
                        .foregroundStyle(.blue)
                    
                    Text("Home View")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("This is a placeholder for the Home tab content")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
            }
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    HomeView()
}