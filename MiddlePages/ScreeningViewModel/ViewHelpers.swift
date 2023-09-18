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
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 40, height: 40)
                .bold()
        }
        .buttonStyle(.plain)
        .padding(.horizontal)
    }
}

//clock / circular indicator
struct CyclicProgressView: View {
    let progress: Double
    let label: String
    let color: Color
    
    init(progress: Double, label: String, color: Color? = nil) {
        self.progress = progress;
        self.label = label;
        self.color = color ?? Color.complement
    }
    
    init(secondsStart: TimeInterval, secondsLeft: TimeInterval, color: Color? = nil) {
        let secondsLeft = secondsLeft;
        
        if secondsLeft > 0 {
//            secondsLeft = 0;
            let minutes = Int(secondsLeft) / 60;
            let seconds = Int(secondsLeft) % 60
            self.label = String(format: "%d:%02d", minutes, seconds);

        } else {
            let minutes = Int(-secondsLeft) / 60;
            let seconds = Int(-secondsLeft) % 60
            self.label = String(format: "%d:%02d", minutes, seconds);

        }
        self.progress = secondsLeft / secondsStart
        
        self.color = color ?? Color.complement;
    }
    
    var body: some View {
        ZStack {
        
            Circle()
                .trim(from: self.progress, to: 1)
                .rotation(.degrees(270))
                .stroke(.black, lineWidth: 3);
            
            Text(self.label)
                .foregroundColor(self.color)
                .font(.inria)
            
            Circle()
                .trim(from:0, to:  self.progress)
                .rotation(.degrees(270))
                .stroke(self.color, lineWidth: 3);
                
        }
        .frame(width: 85, height: 85)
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
