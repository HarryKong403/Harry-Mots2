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
    
    
    @StateObject var viewModel = CircularProgressViewModel()
    @EnvironmentObject var model: ContentModel
    var progress: Double{
        return model.getProgress()
    }
    @State  var showCongratulationsPage = false

    var body: some View {
 
        ZStack {
           // if progress == 0.0 {
                CircleView(circleStartPoint: 0.0, circleStopPoint: 1.0, circleStrokeColor: Color(.systemGray4))
                   // .overlay(
                      //  Text(viewModel.getProgressText(progress: progress))
                          //  .font(.system(size: 25, design:.rounded))
                         //   .foregroundColor(Color(.systemBlue))
                  //  )
           // }
          //  else {
                //wrong answer
                CircleView(circleStartPoint: CGFloat(model.getCorrectAnswerRatio()), circleStopPoint: (model.getCorrectAnswerRatio() + model.getWrongAnswerRatio())  , circleStrokeColor: .yellow)
                //correct answer
                CircleView(circleStartPoint: 0.0, circleStopPoint: CGFloat(model.getCorrectAnswerRatio()), circleStrokeColor: .green)
                    .overlay(
                        Text(viewModel.getProgressText(progress: progress))
                            .font(.system(size: 25, design:.rounded))
                            .foregroundColor(Color(.systemBlue))
                    )
          //  }

               NavigationLink(destination: CongratulationsPageView(), isActive: $viewModel.showCongratulationsPage) {
                    EmptyView()
                }
                .isDetailLink(false)
                

            
        }
        .frame(width: 80, height: 80)
        .padding()
        .onChange(of: progress) { newValue in
            viewModel.checkTestProgress(progress: progress)
        }

        
        
    }
    
}

struct CircleView : View{
    var circleStartPoint : CGFloat
    var circleStopPoint : CGFloat
    var circleStrokeColor : Color
    var body: some View {
        Circle()
            .trim(from:  circleStartPoint, to:  circleStopPoint)
            .stroke(
                circleStrokeColor,
                style: StrokeStyle(lineWidth: 8, lineCap: .square))
            .rotationEffect(Angle(degrees: -90))
    }
}
