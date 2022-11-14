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
            .frame(width: 80, height: 80)
            .overlay(
                Circle()
                    .trim(from: progress(), to: 1)
                    .stroke(
                        style: StrokeStyle(
                            lineWidth: 8,
                            lineCap: .butt
                        )
                )
                    .rotationEffect(Angle(degrees: 270))
                    .foregroundColor(
                        (completed() ? .orange : .blue)
                )
        )
    }
    
    func completed() -> Bool {
        return counter == countTo;
    }
    
    func progress() -> CGFloat {
        return (CGFloat(counter) / CGFloat(countTo))
    }
}

struct TimerProgressTrack: View {
    var body: some View {
        Circle()
            .fill(Color.clear)
            .frame(width: 80, height: 80)
            .overlay(
                Circle().stroke(Color(.systemGray4), lineWidth: 8)
        )
    }
}
struct Clock: View {
    var counter: Int
    var countTo: Int
    
    var body: some View {
        VStack {
            Text(counterToMinutes())
                .font(.system(size: 25, design:.rounded))
                .foregroundColor(Color(.systemBlue))
        }
    }
    
    func counterToMinutes() -> String {
        let currentTime = countTo - counter
        let seconds = currentTime % 60
        let minutes = Int(currentTime / 60)
        
        return "\(minutes):\(String(format: "%02d", seconds))"
    }
    
}

struct TimerView: View {
    var counter: Int
    var countTo: Int
    
    var body: some View {
        ZStack{
            TimerProgressTrack()
            TimerProgressBar(counter: counter, countTo: countTo)
            Clock(counter: counter, countTo: countTo)
        }
    }
}

struct TimerView_Previews: PreviewProvider {
    static var previews: some View {
        TimerView(counter: 15, countTo: 45)
    }
}
