//
//  ScreeningReportView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/20/22.
//

import SwiftUI

//add functionality to send the report to different places...
struct ScreeningReportView: View {
   
    @StateObject var session: ScreeningSession
    
    
    private var report: ScreeningReport {
        self.session.report
    }
    
    
    var questionHeader: some View {
        HStack {
            Text("#")
            Text("Question")
                .fontWeight(.bold)
                .frame(minWidth: 200, maxWidth: .infinity, alignment: .leading)
            Text("Correct")
                .multilineTextAlignment(.center)
                .frame(width: 60)
            Text("Late")
                .multilineTextAlignment(.center)
                .frame(width: 60)
            Text("Hints")
                .multilineTextAlignment(.center)
                .frame(width: 60)
            Text("Instructor Notes")
                .multilineTextAlignment(.center)
                .frame(width: 200)
        }
    }
    
    func question(_ question: ScreeningQuestionReport) -> some View {
        HStack {
            Text(question.index.description)
            Text(question.description.prompt)
                .fontWeight(.bold)
                .frame(minWidth: 200, maxWidth: .infinity, alignment: .leading)
            Text(question.score ? "YES" : "NO")
                .frame(width: 60)
            Text(question.time > question.description.maxTime ? "YES" : "")
                .frame(width: 60)
            Text(question.hints > 0 ? question.hints.description : "")
                .frame(width: 60)
            Text(question.notes)
                .frame(width: 200)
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
                
                Button("Email Results") {
                    
                }
            } header: {
                Text("Summary")
            }
            
            Section {
                self.questionHeader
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
        }
        .navigationTitle("Screening Report")
        .toolbar {
            NavigationLink("Recent Screenings", destination: RecentScreeningView())
        }
        .onAppear {
            self.session.section = .report;
        }
    }
}

struct ScreeningReportView_Previews: PreviewProvider {
    static var previews: some View {
        let session = ScreeningSession();
        session.loadData(bundleName: "modular")
        return ScreeningReportView(session: session)
    }
}
