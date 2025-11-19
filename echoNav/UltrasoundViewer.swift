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
    
    var body: some View {
        ZStack {
            Color.gray.opacity(0.2)
            Text("\(type) view")
                .foregroundColor(.white)
        }
        .aspectRatio(1, contentMode: .fit)
        .cornerRadius(20)
        .shadow(radius: 4)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white.opacity(0.3), lineWidth: 5)
            )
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
