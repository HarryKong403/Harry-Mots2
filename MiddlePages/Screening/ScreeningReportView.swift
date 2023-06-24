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
            Text("ID")
            Text("Media")
                .multilineTextAlignment(.center)
                .frame(width: 70, alignment: .leading)
                .padding(.leading, 15)
            Text("Question")
                .fontWeight(.bold)
                .frame(minWidth: 190, maxWidth: .infinity, alignment: .leading)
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
        }.listRowBackground(Color("ui-commentBackground"))
    }
    
    @State private var showingVideo: URL? = nil;
    @State private var showingPhoto = false
    
    @State private var showingSubmission = false
    
    @State private var searchText = ""
    
    @State private var observationImpressionText = ""
    @State private var observationImpressionChecked = false
    
    @State private var showBasicInfo = false
    
    let categories = ["Default", "A category at a time"]
    @State private var selectedCategory = "Default"
    
    var body: some View {
        ZStack {
            Color.background.ignoresSafeArea()
            VStack{
                HStack {
                    Text("Test Scores")
                        .font(.custom("InriaSans-Regular", size: 36))
                    ZStack {
                        Circle()
                            .fill(Color.orange)
                            .frame(maxWidth: 20)
                            .padding(.top, 5)
                        Text("i")
                            .bold()
                            .font(.custom("InriaSans-Regular", size: 18))
                            .foregroundColor(.white)
                            .padding(.top, 5)
                        
                    }.padding(.leading, 5)
                    Spacer()
                    
                    Text("Basic Info")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .frame(width: 130)
                        .background(Color("ui-commentBackground")).cornerRadius(5)
                        .onTapGesture {
                            showBasicInfo.toggle()
                        }.sheet(isPresented: $showBasicInfo, content: {
                            ZStack{
                                Color.background.ignoresSafeArea()
                                VStack {
                                    Text("Basic Info")
                                }
                            }
                            
                        })
                    
                }.padding()
                HStack {
                    HStack() {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        
                        TextField("Search", text: $searchText)
                            .foregroundColor(.primary)
                        
                        if !searchText.isEmpty {
                            Button(action: {
                                searchText = ""
                            }) {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding(8)
                    .frame(maxWidth: 250, maxHeight: 30)
                    .background(RoundedRectangle(cornerRadius: 10)
                        .fill(Color("ui-commentBackground").opacity(1))
                    )
                    Spacer()
                    HStack {
                        Picker("Categories", selection: $selectedCategory) {
                            ForEach(categories, id: \.self) {
                                Text("\($0)")
                            }
                        }.pickerStyle(.segmented).cornerRadius(10)
                         .colorMultiply(.orange)
                         .frame(width: 280)
                    }.padding(8)
                }.padding()
                
                List {
                    Section {
                        self.questionHeader
                        ForEach(report.questionResults, id: \.description.prompt) { result in
                            self.question(result)
                        }
                    } header: {
                        Text("Details")
                    }
                    .sheet(item: self.$showingVideo) { url in
                        VideoPlayer(player: AVPlayer(url: url as URL))
                    }
                    
                Section {
                    ForEach(report.subjectiveAssessment.questions, id: \.title) { question in
                        self.subjectiveQuestion(question)
                    }
                } header: {
                    Text("Subjective")
                }
                }
                .font(.inriaSmall)
                .scrollContentBackground(.hidden)
            }

                
        }
    }
    
    func subjectiveQuestion(_ question: ScreeningSubjectiveQuestion) -> some View {
        Text("\(question.title): \(Int(question.answer))")
    }
    
    func question(_ question: ScreeningQuestionReport) -> some View {
        HStack {
            Text((question.index + 1).description)
            HStack {
             //   if let url = question.videoURL {
                    Button {
                       // showingVideo = url as URL;
                    } label: {
                        Image(systemName: "video")
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(.black)
                            .frame(width: 15, height: 15)
                    }
                   
       //         }
           //     if let url = question.photo {
                    Button {
                        //    showingPhoto = true
                    } label: {
                        Image(systemName: "headphones")
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(.black)
                            .frame(width: 12, height: 12)
                    }
                    .sheet(isPresented: $showingPhoto) {
                    //    Image(uiImage: url)
                    }
                Button {
                        //    showingPhoto = true
                    } label: {
                        Image(systemName: "camera")
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(.black)
                            .frame(width: 15, height: 15)
                    }
                    .sheet(isPresented: $showingPhoto) {
                    //    Image(uiImage: url)
                    }
          //      }
            }
            .frame(width: 60)
            .padding(.horizontal)
            
         
            Text(question.description.prompt)
                .fontWeight(.bold)
                .frame(minWidth: 200, maxWidth: .infinity, alignment: .leading)
            
            Text(question.score ? "1" : "0")
                .frame(width: 60)
            Text(question.time > question.description.maxTime ? "LATE" : "")
                .frame(width: 60)
            Text(question.hints > 0 ? question.hints.description : "")
                .frame(width: 60)
            Text(question.notes)
                .frame(width: 200)
        }
    }
}

//Spacer()
//                VStack{
//                    HStack {
//                        Text("Observation + Impression Comments")
//                            .font(.custom("InriaSans-regular", size: 20))
//                        ZStack {
//                            Circle()
//                                .fill(Color.black)
//                                .frame(maxWidth: 20)
//                                .padding(.top, 5)
//                            Text("i")
//                                .bold()
//                                .font(.custom("InriaSans-Regular", size: 18))
//                                .foregroundColor(.white)
//                                .padding(.top, 5)
//
//                        }.padding(.leading, 5)
//
//                        Spacer().frame(maxWidth: 300)
//                        ScreeningCheckBoxView(isChecked: $observationImpressionChecked)
//                        Text("Opt-out")
//                            .font(.custom("InriaSans-Regular", size: 26))
//                    }
//                    TextField("Type here...", text: $observationImpressionText)
//                        .font(.custom("InriaSans-Regular", size: 20))
//                        .padding(.leading, 20)
//                        .padding(.bottom, 150)
//                        .frame(maxWidth: 795, maxHeight: 200)
//                        .background(Color("ui-commentBackground"))
//                        .cornerRadius(5)
//                }
//
                
//                .toolbar {
//                    NavigationLink("Recent Screenings", destination: ScreeningRecents())
//                        .font(.inriaSmall)
//                    NavigationLink("Custom Report", destination: ScreeningAdvancedView(session: session))
//                        .font(.inriaSmall)
//                }
//                .toolbar {
//                    Button("Submit Results") {
//                        showingSubmission = true
//                    }
//                    .font(.inriaSmall)
//                    .popover(isPresented: $showingSubmission) {
//                        VStack {
//                            Group {
//                                Button("Save Local") {
//
//                                }
//
//                                Button("Upload to Server") {
//
//                                }
//
//                                Button("Email") {
//                                    //don't upload media (since too large)
//                                }
//                            }.padding(3)
//                        }.padding()
//                    }
//                }.scrollContentBackground(.hidden)
//                 .onAppear {
//                        self.session.section = .report;
//                        self.session.masterReports?.wrappedValue.append(self.report)
//                    }

struct ScreeningReportView_Previews: PreviewProvider {
    static var previews: some View {
        let session = ScreeningSession();
        session.loadData(bundleName: "modular")
        return ScreeningReportView(session: session)
    }
}

