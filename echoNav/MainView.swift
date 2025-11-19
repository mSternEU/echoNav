//
//  MainView.swift
//  MainScreen
//
//  Created by user286725 on 06.11.25.
//

import SwiftUI

struct MainView: View {
    @State private var showToolbar = true
    @State private var cursorPosition = CGPoint(x: 150, y: 150)
    @State private var isDragging = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {

                // Toolbar
                if showToolbar {
                    HStack {
                        Text("3D Ultrasound Viewer")
                            .font(.title2)
                            .fontWeight(.semibold)
                        Spacer()
                        Image(systemName: "gearshape")
                            .imageScale(.large)
                    }
                    .padding()
                    .background(Color(white: 0.1))
                    .foregroundColor(.white)
                }

                Divider()

                // Ultrasound Viewer
                GeometryReader { geo in
                    ZStack {
                        UltrasoundViewer()
                            .frame(maxWidth: .infinity, maxHeight: .infinity)

                        let radius: CGFloat = 9
                        let gap = radius * 2

                        // Vertical line
                       /* Path { p in
                            p.move(to: CGPoint(x: cursorPosition.x, y: 0))
                            p.addLine(to: CGPoint(x: cursorPosition.x, y: cursorPosition.y - radius))
                            p.move(to: CGPoint(x: cursorPosition.x, y: cursorPosition.y + radius))
                            p.addLine(to: CGPoint(x: cursorPosition.x, y: geo.size.height))
                        }
                        .stroke(.red.opacity(0.7), lineWidth: isDragging ? 2 : 1)

                        // Horizontal line
                        Path { p in
                            p.move(to: CGPoint(x: 0, y: cursorPosition.y))
                            p.addLine(to: CGPoint(x: cursorPosition.x - radius, y: cursorPosition.y))
                            p.move(to: CGPoint(x: cursorPosition.x + radius, y: cursorPosition.y))
                            p.addLine(to: CGPoint(x: geo.size.width, y: cursorPosition.y))
                        }
                        .stroke(.red.opacity(0.7), lineWidth: isDragging ? 2 : 1)

                        // Circle in the center
                        Circle()
                            .stroke(.red, lineWidth: isDragging ? 3 : 2)
                            .frame(width: gap, height: gap)
                            .position(cursorPosition)
                        */
                        /*// Position Overlay
                        VStack(alignment: .leading, spacing: 4) {
                            Text(String(format: "X: %.0f", cursorPosition.x))
                            Text(String(format: "Y: %.0f", cursorPosition.y))
                        }
                        .font(.system(size: 14, weight: .medium, design: .monospaced))
                        .padding(8)
                        .background(Color.black.opacity(0.5))
                        .cornerRadius(8)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxHeight: .infinity, alignment: .topLeading) */

                    }
                    .background(.black)
                    .gesture(
                        DragGesture(minimumDistance: 0, coordinateSpace: .local)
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
                        withAnimation {
                            showToolbar.toggle()
                        }
                    }
                }
            }
            .background(Color.black.ignoresSafeArea())
            .navigationBarHidden(true)
        }
    }
}


#Preview {
    MainView()
}
