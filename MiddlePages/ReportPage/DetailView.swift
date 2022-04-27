//
//  DetailView.swift
//  ReportPage
//
//  Created by Luke Wangsness on 9/1/21.
//

import SwiftUI

struct DetailView: View {
    
    private var questions = [
        Question(id: 1, text: "Question 1 Text", category: "Attention to Environment", correct: true),
        Question(id: 2, text: "Question 2 Text", category: "Play", correct: false),
        Question(id: 3, text: "Question 3 Text", category: "Semantics", correct: true)
    ]
    
    var body: some View {
        VStack(spacing:0) {
            DescriptionRow()
                .background(Color.gray)
            ForEach(questions) { question in
                QuestionRow(question: question)
                Divider()
            }
        }
    }
}

struct DescriptionRow: View {
    private let columns = ["Id", "Media", "Question", "P/R", "Category", "Notes", "Selected Answer", "Score"]
    
    var body: some View {
        HStack {
            Group {
                Text("Id")
                    .frame(width: ColumnSizes.id)
                Divider()
                Text("Media")
                    .frame(width: ColumnSizes.media)
                Divider()
                Text("Question")
                    .frame(width: ColumnSizes.question)
                Divider()
                Text("P/R")
                    .frame(width: ColumnSizes.pr)
                Divider()
            }
            Group {
                Text("Category")
                    .frame(width:ColumnSizes.category)
                Divider()
                Text("Notes")
                    .frame(width: ColumnSizes.notes)
                Divider()
                Text("Selected Answer")
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(width: ColumnSizes.selectedAnswer)
                Divider()
                Text("Score")
                    .frame(width: ColumnSizes.score)
            }
        }
        .padding()
    }
}

struct QuestionRow: View {
    var question: Question
    
    var body: some View {
        HStack {
            Group {
                Text("\(question.id)")
                    .frame(width: ColumnSizes.id)
                Divider()
                MediaButtons()
                    .frame(width: ColumnSizes.media)
                Divider()
                Text(question.text)
                    .frame(width: ColumnSizes.question)
                Divider()
                Text("0/0")
                    .frame(width: ColumnSizes.pr)
                Divider()
            }
            Group {
                Text(question.category)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(width: ColumnSizes.category)
                Divider()
                Text(question.notes)
                    .frame(width: ColumnSizes.notes)
                Divider()
                Text("N/A")
                    .frame(width: ColumnSizes.selectedAnswer)
                Divider()
                Text(question.score)
                    .frame(width: ColumnSizes.score)
            }
        }
        .padding()
        .background(getRowColor().opacity(0.4))
    }
    
    private func getRowColor() -> Color {
        if question.correct {
            return Color.green
        } else {
            return Color.red
        }
    }
    
}

struct MediaButtons: View {
    var body: some View {
        HStack {
            Button {
                print("Video")
            } label: {
                Image(systemName: "video")
            }
            .buttonStyle(BorderlessButtonStyle())
            
            Button {
                print("Audio")
            } label: {
                Image(systemName: "mic")
            }
            .buttonStyle(BorderlessButtonStyle())
            
            Button {
                print("Camera")
            } label: {
                Image(systemName: "camera")
            }
            .buttonStyle(BorderlessButtonStyle())
        }
        .foregroundColor(.black)
    }
}

struct Question: Identifiable {
    let id: Int
    let text: String
    let category: String
    let correct: Bool
    var notes = ""
    
    var score: String {
        if correct {
            return "1"
        } else {
            return "0"
        }
    }
}

private struct ColumnSizes {
    static let id: CGFloat = 15
    static let media: CGFloat = 80
    static let question: CGFloat = 260
    static let pr: CGFloat = 30
    static let category: CGFloat = 100
    static let notes: CGFloat = 80
    static let selectedAnswer: CGFloat = 75
    static let score: CGFloat = 45
}


struct DetailView_Previews: PreviewProvider {
    static var previews: some View {
        DetailView()
    }
}
