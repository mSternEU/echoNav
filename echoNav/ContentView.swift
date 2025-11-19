//
//  ContentView.swift
//  echoNav
//
//  Created by user286705 on 11/14/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab: Tab = .home
    @State private var columnVisibility: NavigationSplitViewVisibility = .detailOnly
    
    var body: some View {
        NavigationSplitView(columnVisibility: $columnVisibility) {
            SidebarView(selectedTab: $selectedTab)
        } detail: {
            TabView(selection: $selectedTab) {
                HomeView()
                    .tabItem {
                        Label("Home", systemImage: "house")
                    }
                    .tag(Tab.home)
                
                LiveView()
                    .tabItem {
                        Label("Live", systemImage: "play.circle")
                    }
                    .tag(Tab.live)
                
                RecordingView()
                    .tabItem {
                        Label("Recording", systemImage: "record.circle")
                    }
                    .tag(Tab.recording)
                
                ViewTab()
                    .tabItem {
                        Label("View", systemImage: "eye")
                    }
                    .tag(Tab.view)
            }
        }
        .navigationSplitViewStyle(.balanced)
    }
}

#Preview {
    ContentView()
}
