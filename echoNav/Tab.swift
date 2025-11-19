//
//  ContentView.swift
//  echoNav
//
//  Created by user286705 on 11/14/25.
//

import Foundation

enum Tab: String, CaseIterable, Identifiable {
    case home
    case live
    case recording
    case view
    
    var id: String { self.rawValue }
    
    var title: String {
        switch self {
        case .home:
            return "Home"
        case .live:
            return "Live"
        case .recording:
            return "Recording"
        case .view:
            return "View"
        }
    }
    
    var iconName: String {
        switch self {
        case .home:
            return "house"
        case .live:
            return "play.circle"
        case .recording:
            return "record.circle"
        case .view:
            return "eye"
        }
    }
}