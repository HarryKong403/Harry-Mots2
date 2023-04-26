//
//  ScreeningReportView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/20/22.
//

import SwiftUI
import AVKit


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
            Text(question.description.prompt)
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
            Text(question.hints > 0 ? question.hints.description : "")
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
                Text(report.profile.firstName + " " + report.profile.lastName)
                Text("Score: \(report.score) out of \(report.questionResults.count)")
                
               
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
            .sheet(item: self.$showingVideo) { url in
                VideoPlayer(player: AVPlayer(url: url as URL))
            }

            
            Section {
                ForEach(report.subjectiveAssesment.questions, id: \.title) { question in
                    self.subjectiveQuestion(question)
                }
            } header: {
                Text("Subjective")
            }
        }
        .background(Color.background.ignoresSafeArea())
        .font(.inriaSmall)
        .navigationTitle("Screening Report")
        .toolbar {
            NavigationLink("Recent Screenings", destination: ScreeningRecents())
                .font(.inriaSmall)
            NavigationLink("Custom Report", destination: ScreeningAdvancedView(session: session))
                .font(.inriaSmall)
        }
        .toolbar {
            Button("Submit Results") {
                showingSubmission = true
            }
            .font(.inriaSmall)
            .popover(isPresented: $showingSubmission) {
                VStack {
                    Group {
                        Button("Save Local") {
                            
                        }
                        
                        Button("Upload to Server") {
                            
                        }
                        
                        Button("Email") {
                            //don't upload media (since too large)
                        }
                    }.padding(3)
                }.padding()
            }
        }
        .onAppear {
            self.session.section = .report;
            self.session.masterReports?.wrappedValue.append(self.report)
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
