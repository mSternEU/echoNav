//
//  UltrasoundViewer.swift
//  MainScreen
//
//  Created by user286725 on 06.11.25.
//

import SwiftUI
import SceneKit
import Combine

struct UltrasoundViewer: View {
    @StateObject private var viewModel = VolumeViewModel()
    
    var body: some View {
        VStack(spacing: 20) { // Abstand zwischen den Zeilen
            HStack(spacing: 20) { // Abstand zwischen axial & sagittal
                SliceView(type: .axial, viewModel: viewModel)
                SliceView(type: .sagittal, viewModel: viewModel)
            }
            
            HStack(spacing: 20) { // Abstand zwischen coronal & 3D View
                SliceView(type: .coronal, viewModel: viewModel)
                Volume3DView(viewModel: viewModel)
            }
            
            // ---- 3D Cursor Position Overlay ----
                Text(String(format: "X: %.2f   Y: %.2f   Z: %.2f",
                            viewModel.crosshairPosition.x,
                            viewModel.crosshairPosition.y,
                            viewModel.crosshairPosition.z))
                    .foregroundColor(.white)
                    .font(.system(size: 16, weight: .medium, design: .monospaced))
                    .padding(8)
                    .background(Color.black.opacity(0.5))
                    .cornerRadius(8)
        }
        .padding(20) // Abstand zum Rand
        .background(Color.black)
    }
}


#Preview {
    UltrasoundViewer()
}

// MARK: - Dummy Components for Compilation

final class VolumeViewModel: ObservableObject {
    @Published var crosshairPosition = SIMD3<Float>(0.5, 0.5, 0.5)
}

struct SliceView: View {
    enum SliceType { case axial, sagittal, coronal }
    let type: SliceType
    @ObservedObject var viewModel: VolumeViewModel
    
    @State private var isDragging = false
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                // Hintergrund
                Color.gray.opacity(0.15)
                    .cornerRadius(20)
                    .shadow(radius: 4)
                
                // ----------------------------
                //        CROSSHAIR
                // ----------------------------
                CrosshairShape(
                    center: projectedPoint(size: geo.size),
                    radius: 9,
                    isDragging: isDragging
                )
                .stroke(Color.red.opacity(0.8), lineWidth: isDragging ? 2 : 1)
                .shadow(color: .red.opacity(0.7), radius: 4)
                
                // Kreis separat (mit dickerer Linie)
                Circle()
                    .stroke(Color.red, lineWidth: isDragging ? 3 : 2)
                    .shadow(color: .red.opacity(0.6), radius: 4)
                    .frame(width: 18, height: 18)
                    .position(projectedPoint(size: geo.size))
                
                Text("\(type) view")
                    .foregroundColor(.white)
            }
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        isDragging = true
                        updateCrosshair(drag: value.location, size: geo.size)
                    }
                    .onEnded { _ in
                        withAnimation(.easeOut(duration: 0.2)) {
                            isDragging = false
                        }
                    }
            )
        }
        .aspectRatio(1, contentMode: .fit)
    }
    
    // MARK: - Mapping 3D → 2D
    private func projectedPoint(size: CGSize) -> CGPoint {
        let p = viewModel.crosshairPosition
        
        switch type {
        case .axial:     return CGPoint(x: CGFloat(p.x)*size.width,
                                        y: CGFloat(p.y)*size.height)
        case .sagittal:  return CGPoint(x: CGFloat(p.z)*size.width,
                                        y: CGFloat(p.y)*size.height)
        case .coronal:   return CGPoint(x: CGFloat(p.x)*size.width,
                                        y: CGFloat(p.z)*size.height)
        }
    }
    
    // MARK: - Mapping Drag → 3D
    private func updateCrosshair(drag: CGPoint, size: CGSize) {
        var p = viewModel.crosshairPosition
        
        switch type {
        case .axial:
            p.x = Float(drag.x / size.width)
            p.y = Float(drag.y / size.height)
        case .sagittal:
            p.z = Float(drag.x / size.width)
            p.y = Float(drag.y / size.height)
        case .coronal:
            p.x = Float(drag.x / size.width)
            p.z = Float(drag.y / size.height)
        }
        
        viewModel.crosshairPosition = simd_clamp(p, SIMD3<Float>(0,0,0), SIMD3<Float>(1,1,1))

    }
}



struct Volume3DView: View {
    @ObservedObject var viewModel: VolumeViewModel
    
    var body: some View {
        // SceneKit funktioniert in Previews nicht immer, daher Fallback:
        if ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1" {
            ZStack {
                Color.gray
                Text("3D View (Preview Mode)")
                    .foregroundColor(.white)
            }
        } else {
            SceneView(scene: SCNScene(), options: [.allowsCameraControl])
                .aspectRatio(1, contentMode: .fit)
                .cornerRadius(20)
                .shadow(radius: 4)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.white.opacity(0.3))
                )
        }
    }
}
struct CrosshairShape: Shape {
    var center: CGPoint
    var radius: CGFloat
    var isDragging: Bool
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        // ----- VERTIKAL -----
        path.move(to: CGPoint(x: center.x, y: 0))
        path.addLine(to: CGPoint(x: center.x, y: center.y - radius))
        
        path.move(to: CGPoint(x: center.x, y: center.y + radius))
        path.addLine(to: CGPoint(x: center.x, y: rect.height))
        
        // ----- HORIZONTAL -----
        path.move(to: CGPoint(x: 0, y: center.y))
        path.addLine(to: CGPoint(x: center.x - radius, y: center.y))
        
        path.move(to: CGPoint(x: center.x + radius, y: center.y))
        path.addLine(to: CGPoint(x: rect.width, y: center.y))
        
        return path
    }
}
