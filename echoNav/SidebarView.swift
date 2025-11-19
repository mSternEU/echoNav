//
//  ContentView.swift
//  echoNav
//
//  Created by user286705 on 11/14/25.
//

import SwiftUI

struct SidebarView: View {
    @Binding var selectedTab: Tab
    
    var body: some View {
        List {
            ForEach(Tab.allCases) { tab in
                Button(action: {
                    selectedTab = tab
                }) {
                    Label(tab.title, systemImage: tab.iconName)
                        .foregroundColor(selectedTab == tab ? .accentColor : .primary)
                }
            }
        }
        .navigationTitle("Navigation")
        .listStyle(.sidebar)
    }
}

#Preview {
    NavigationSplitView {
        SidebarView(selectedTab: .constant(.home))
    } detail: {
        Text("Detail-View")
    }
}
