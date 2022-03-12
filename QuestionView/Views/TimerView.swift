//
//  TimerView.swift
//  QuestionView
//
//  Created by Saja Alayadi on 22/02/2022.
//

import Foundation
import SwiftUI

// All the views in this file are used to create the timer circle:

struct TimerProgressBar: View {
    var counter: Int
    var countTo: Int
    
    var body: some View {
        Circle()
            .fill(Color.clear)
            .frame(width: 90, height: 90)
            .overlay(
                Circle().trim(from:0, to: progress())
                    .stroke(
                        style: StrokeStyle(
                            lineWidth: 10,
                            lineCap: .round,
                            lineJoin:.round
                        )
                )
                    .rotationEffect(Angle(degrees: 270.0))//to start from top
                    .foregroundColor(
                        (completed() ? Color(hex: 0xF4A127) : Color.blue)  // or BC7200
                ).animation(
                    .easeInOut(duration: 0.2)
                )
        )
    }
    
    func completed() -> Bool {
        return progress() == 1
    }
    
    func progress() -> CGFloat {
        return (CGFloat(counter) / CGFloat(countTo))
    }
}

struct TimerProgressTrack: View {
    var body: some View {
        Circle()
            .fill(Color.clear)
            .frame(width: 90, height: 90)
            .overlay(
                Circle().stroke(Color(.systemGray4), lineWidth: 10)
        )
    }
}
struct Clock: View {
    var counter: Int
    var countTo: Int
    
    var body: some View {
        VStack {
            Text(counterToMinutes())
                .font(.system(size: 30, design:.rounded))
                .foregroundColor(Color(.systemBlue))
        }
    }
    
    func counterToMinutes() -> String {
        let currentTime = countTo - counter
        let seconds = currentTime % 60
        let minutes = Int(currentTime / 60)
        
        return "\(minutes):\(seconds < 10 ? "0" : "")\(seconds)"
    }
    
}
