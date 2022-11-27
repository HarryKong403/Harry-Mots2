//
//  ScreeningReportView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/20/22.
//

import SwiftUI

//add functionality to send the report to different places...
struct ScreeningReportView: View {
    let report: ScreeningReport
    
    func question(_ question: ScreeningQuestionReport) -> some View {
        VStack(alignment: .leading) {
            Text(question.description.prompt)
                .fontWeight(.bold)
            Text("Correct: \(question.score ? "true" : "false")")
            Text("Time (sec): \(String(format: "%.2f", question.time))")
            Text("Instructor Notes: \(question.notes)")
        }
    }
    
    func subjectiveQuestion(_ question: ScreeningSubjectiveQuestion) -> some View {
        Text("\(question.title): \(Int(question.answer))")
    }
    
    var body: some View {
        List {
            Section {
                Text(report.profile.firstName + " " + report.profile.lastName)
                Text("Score: \(report.score) out of \(report.questionResults.count)")
            } header: {
                Text("Summary")
            }
            
            Section {
                ForEach(report.questionResults, id: \.description.prompt) { result in
                    self.question(result)
                }
            } header: {
                Text("Questions")
            }
            
            Section {
                ForEach(report.subjectiveAssesment.questions, id: \.title) { question in
                    self.subjectiveQuestion(question)
                }
            } header: {
                Text("Subjective")
            }
            
            Button("Email Results") {
                
            }
        }
        .navigationTitle("Screening Report")
    }
}

struct ScreeningReportView_Previews: PreviewProvider {
    static var previews: some View {
        let session = ScreeningSession();
        session.loadData(bundleName: "modular")
        return ScreeningReportView(report: session.report)
    }
}
