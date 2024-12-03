//
//  DrawingView.swift
//  MiddlePages
//
//  Created by Ashani Sinha on 4/21/24.
//

import SwiftUI
import PencilKit

struct DrawingView : UIViewRepresentable {
    @Binding var canvas : PKCanvasView
    func updateUIView(_ uiView: UIViewType, context: Context) {
        //
    }
    
    
    func makeUIView (context: Context) -> PKCanvasView {
        canvas.drawingPolicy = .anyInput
        return canvas
    }
}
