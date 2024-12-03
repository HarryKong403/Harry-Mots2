//
//  QuestionFilterLogicPractice.swift
//  MiddlePages
//
//  Created by Sampson Ezieme on 6/24/24.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var questionManager = QuestionManager()
    
    var body: some View {
        VStack {
            Picker("Select Time Limit", selection: $questionManager.selectedTimeLimit) {
                ForEach(questionManager.timeOptions, id: \.self) { option in
                    Text(option == Int.max ? "Unlimited" : "\(option / 60) mins")
                }
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding()
            
            AgeRangeSelectionView(selectedAgeRanges: $questionManager.selectedAgeRanges)
            
            List {
                ForEach($questionManager.categories) { $category in
                    Toggle(isOn: $category.isEnabled) {
                        Text(category.name)
                    }
                }
            }
            
            Button(action: {
                let questions = questionManager.generateQuestions()
                print(questions)
            }) {
                Text("Generate Questions")
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
        }
        .padding()
    }
}

struct AgeRangeSelectionView: View {
    @Binding var selectedAgeRanges: [ClosedRange<Double>]
    let ageRanges = [
        0.0...0.5, 0.6...1.0, 1.1...2.0, 2.1...3.0,
        3.1...4.0, 4.1...5.0, 5.1...7.0, 7.1...9.0, 9.1...Double.greatestFiniteMagnitude
    ]
    
    var body: some View {
        VStack {
            Text("Select Age Ranges")
                .font(.headline)
            
            ForEach(ageRanges, id: \.self) { range in
                Toggle(isOn: Binding(
                    get: { self.selectedAgeRanges.contains(where: { $0 == range }) },
                    set: { isSelected in
                        if isSelected {
                            self.selectedAgeRanges.append(range)
                        } else {
                            self.selectedAgeRanges.removeAll { $0 == range }
                        }
                    }
                )) {
                    Text("\(range.lowerBound) - \(range.upperBound == Double.greatestFiniteMagnitude ? "9+" : "\(range.upperBound)")")
                }
            }
        }
        .padding()
    }
}

@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}


