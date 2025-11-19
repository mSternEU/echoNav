//
//  ContentView.swift
//  echoNav
//
//  Created by user286705 on 11/14/25.
//

import SwiftUI

struct LiveView: View {
    @State private var showToolbar = true
    @State private var cursorPosition = CGPoint(x: 150, y: 150)
    @State private var isDragging: Bool = false
   
    
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Toolbar oben
                if showToolbar {
                    HStack {
                        Text("3D Ultrasound Viewer")
                            .font(.title2)
                            .fontWeight(.semibold)
                        Spacer()
                        Button {
                            // Einstellungen öffnen
                        } label: {
                            Image(systemName: "gearshape")
                                .imageScale(.large)
                        }
                    }
                    .padding()
                    .background(Color(white: 0.1))
                    .foregroundColor(.white)
                }
                
                Divider()
                
                // UltrasoundViewer mit Crosshair
                GeometryReader { geo in
                    ZStack {
                        UltrasoundViewer()
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                         
                        
                        
                    .background(Color.black)
                    .gesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { value in
                                isDragging = true
                                
                                let x = min(max(0, value.location.x), geo.size.width)
                                let y = min(max(0, value.location.y), geo.size.height)
                                cursorPosition = CGPoint(x: x, y: y)
                            }
                            .onEnded { _ in
                                withAnimation(.easeOut(duration: 0.15)) {
                                    isDragging = false
                                }
                            }
                    )
                    
                    .onTapGesture(count: 2) {
                        // Toolbar ein/ausblenden
                        withAnimation {
                            showToolbar.toggle()
                        }
                    }
                }
            }
            .background(Color.black.ignoresSafeArea())
            .navigationBarHidden(false)
            .navigationTitle("3D Echo Viewer")
            .navigationBarTitleDisplayMode(.large)        }
    }
}




#Preview {
    LiveView()
}
