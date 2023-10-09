//
//  ScreeningReportView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/20/22.
//

import SwiftUI


//add functionality to send the report to different places...
struct AdvancedViewView: View {
   
    @EnvironmentObject var sessionViewModel: SessionViewModel
    
    private var report: ScreeningReport? {
        self.sessionViewModel.report
    }
    
    var questionHeader: some View {
        HStack {
            Text("#")
            Text("Question")
                .fontWeight(.bold)
                .frame(minWidth: 200, maxWidth: .infinity, alignment: .leading)
            Text("Media")
                .multilineTextAlignment(.center)
                .frame(width: 60)
            Text("Score")
                .multilineTextAlignment(.center)
                .frame(width: 60)
            Text("Late")
                .multilineTextAlignment(.center)
                .frame(width: 60)
            Text("Hints")
                .multilineTextAlignment(.center)
                .frame(width: 60)
            Text("Notes")
                .multilineTextAlignment(.center)
                .frame(width: 200)
        }
    }
    
    @State private var showingVideo: URL? = nil;
    @State private var showingPhoto = false
    
    func question(_ question: ScreeningQuestionReport) -> some View {
        HStack {
            Text((question.index + 1).description)
            Text(question.description.question)
                .fontWeight(.bold)
                .frame(minWidth: 200, maxWidth: .infinity, alignment: .leading)
            HStack {
                if let url = question.videoURL {
                    Button {
                        showingVideo = url as URL;
                    } label: {
                        Image(systemName: "video")
                    }
                   
                }
                if let url = question.photo {
                    Button {
                        showingPhoto = true
                    } label: {
                        Image(systemName: "camera")
                    }
                    .sheet(isPresented: $showingPhoto) {
                        Image(uiImage: url)
                    }
                }
            }
            .frame(width: 60)
            
            Text(question.score ? "1" : "0")
                .frame(width: 60)
            Text(question.time > question.description.maxTime ? "LATE" : "")
                .frame(width: 60)
            Text(question.prompts > 0 ? question.description.prompt : "")
                .frame(width: 60)
            Text(question.procedures > 0 ? question.description.procedure : "")
                .frame(width: 60)
            Text(question.notes)
                .frame(width: 200)
        }
        .listRowBackground(question.score ? Color.green.opacity(0.4) : Color.red.opacity(0.4))
    }
    
    func subjectiveQuestion(_ question: ScreeningSubjectiveQuestion) -> some View {
        Text("\(question.title): \(Int(question.answer))")
    }
    
    @State private var showingSubmission = false
    
    var body: some View {
        List {
            Section {
                if let report = sessionViewModel.report {
                    Text(report.profile.firstName + " " + report.profile.lastName)
                    Text("Score: \(report.score) out of \(report.questionResults.count)")
                }
                
               
            } header: {
                Text("Summary")
            }
            
            Section {
                self.questionHeader
                if let report = sessionViewModel.report {
                    ForEach(report.questionResults, id: \.description.prompt) { result in
                        self.question(result)
                    }
                }
            } header: {
                Text("Questions")
            }

            
            Section {
                if let report = sessionViewModel.report {
                    ForEach(report.subjectiveAssessment.questions, id: \.title) { question in
                        self.subjectiveQuestion(question)
                    }
                }
            } header: {
                Text("Subjective")
            }
        }
        .navigationTitle("Custom Report")
        .toolbar {
            NavigationLink("Recent Screenings", destination: ScreeningRecents())
                .font(.inriaSmall)
        }
        .onAppear {
            self.sessionViewModel.section = .advancedReport;
        }
    }
}

#Preview {
    AdvancedViewView()
        .environmentObject(SessionViewModel())
}
