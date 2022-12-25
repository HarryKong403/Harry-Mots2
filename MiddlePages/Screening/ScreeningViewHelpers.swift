//
//  ScreeningViewHelpers.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/16/22.
//

import SwiftUI

struct AnswerChoice: View {
    let title: String
    let action: () -> ()
    
    var body: some View {
        Button(title, action: action)
            .foregroundColor(.white)
            .padding(5)
            .padding(.horizontal, 5)
            .background(Color.blue)
            .cornerRadius(5)
    }
}

struct QuestionControl: View {
    let systemName: String
    let action: () -> ()
    
    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
        }
        .buttonStyle(.borderless)
    }
}

//clock / circular indicator
struct CyclicProgressView: View {
    let progress: Double
    let label: String
    
    init(progress: Double, label: String) {
        self.progress = progress;
        self.label = label;
    }
    
    init(secondsStart: TimeInterval, secondsLeft: TimeInterval) {
        var secondsLeft = secondsLeft;
        if secondsLeft < 0 {
            secondsLeft = 0;
        }
        self.progress = secondsLeft / secondsStart
        
        let minutes = Int(secondsLeft) / 60;
        let seconds = Int(secondsLeft) % 60
        self.label = String(format: "%d:%02d", minutes, seconds);
    }
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(.black)
            
            Text(self.label)
                .foregroundColor(.accentColor)
            
            Circle()
                .trim(from: 1 - self.progress, to: 1)
                .rotation(.degrees(270))
                .stroke(Color.accentColor);
                
        }
        .frame(width: 50, height: 50)
    }
}

struct ScreeningViewHelpers_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 40) {
            AnswerChoice(title: "Hello") {
                
            }
            QuestionControl(systemName: "photo") {
                
            }
            CyclicProgressView(secondsStart: 60, secondsLeft: 20)
        }
    }
}
