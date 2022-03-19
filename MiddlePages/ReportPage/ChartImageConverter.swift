//
//  ChartImageConverter.swift
//  ReportPage
//
//  Created by Luke Wangsness on 9/23/21.
//
//  adapted from: https://stackoverflow.com/questions/57200521/how-to-convert-a-view-not-uiview-to-an-image
//

import SwiftUI

extension UIView {
    func asImage(rect: CGRect) -> UIImage {
        let renderer = UIGraphicsImageRenderer(bounds: rect)
        return renderer.image { rendererContext in
            layer.render(in: rendererContext.cgContext)
        }
    }
}

func convertToPNG(view: UIView) -> NSData {
    UIGraphicsBeginImageContextWithOptions(view.frame.size, false, 0.0)
    let context: CGContext = UIGraphicsGetCurrentContext()!
    
    view.layer.render(in: context)
    
    let image = UIGraphicsGetImageFromCurrentImageContext()
    
    UIGraphicsEndImageContext()
    
    return image!.pngData()! as NSData
}

struct RectGetter: View {
    @Binding var rect: CGRect

    var body: some View {
        GeometryReader { proxy in
            self.createView(proxy: proxy)
        }
    }

    func createView(proxy: GeometryProxy) -> some View {
        DispatchQueue.main.async {
            self.rect = proxy.frame(in: .global)
        }

        return Rectangle().fill(Color.clear)
    }
}
