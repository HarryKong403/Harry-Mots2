//
//  CircularProgressView.swift
//  QuestionView
//
//  Created by Saja Alayadi on 22/02/2022.
//

import Foundation
import SwiftUI

// This view used to create the screening progress circle
struct CircularProgressView: View {
    var progress: Double

    var body: some View {
        let progressText = String(format: "%.0f%%", progress * 100)
        
        ZStack {
            Circle()
                .stroke(Color(.systemGray4), lineWidth: 10)
            Circle()
                .trim(from: 0, to: CGFloat(self.progress))
                .stroke(
                    Color.blue,
                    style: StrokeStyle(lineWidth: 10, lineCap: .round))
                .rotationEffect(Angle(degrees: -90))
                .overlay(
                    Text(progressText)
                        .font(.system(size: 30, design:.rounded))
                        .foregroundColor(Color(.systemBlue))
                )
        }
        .frame(width: 90, height: 90)
        .padding()
    }
}
