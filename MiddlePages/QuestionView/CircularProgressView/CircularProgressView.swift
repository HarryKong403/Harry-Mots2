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
    
    @StateObject var viewModel = CircularProgressViewModel()

    var body: some View {
 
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
                    Text(viewModel.getProgressText(progress: progress))
                        .font(.system(size: 30, design:.rounded))
                        .foregroundColor(Color(.systemBlue))
                )
            NavigationLink(destination: CongratulationsPageView(), isActive: $viewModel.showCongratulationsPage) {
                EmptyView()
            }
            .isDetailLink(false)
        }
        .frame(width: 90, height: 90)
        .padding()
        .onChange(of: progress) { newValue in
            viewModel.checkTestProgress(progress: progress)
        }
        
    }
    
}
