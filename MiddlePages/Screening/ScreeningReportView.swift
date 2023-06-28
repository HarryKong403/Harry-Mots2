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
   
    @Environment(\.presentationMode) var presentationMode
    @StateObject var session: ScreeningSession

    private var report: ScreeningReport {
        self.session.report
    }
    
    @State private var showingVideo: URL? = nil;
    @State private var showingPhoto = false
    
    @State private var showingSubmission = false
    
    @State private var searchText = ""
    
    @State private var observationImpressionText = ""
    @State private var observationImpressionTextIsSaved = false
    @State private var observationImpressionOptedOut = false
    
    @State private var showBasicInfo = false
    
    let categories = ["Default", "A category at a time"]
    @State private var selectedCategory = "Default"
    
    var body: some View {
        ZStack {
            Color.background.ignoresSafeArea()
                VStack{
                    screeningReportViewHeader
                    
                    assessmentDetails
                    
                    observationImpressionComments
                }.padding()
        }
    }
    
    var questionHeader: some View {
        HStack {
            Text("ID")
            Text("Media")
                .frame(width: 70, alignment: .leading)
                .padding(.leading, 10)
            Text("Question")
                .frame(maxWidth: 220,  alignment: .leading)
            Text("Score")
                .frame(width: 60)
            Text("Late")
                .frame(width: 60)
            Text("Hints")
                .frame(width: 60)
            Text("Notes")
                .frame(width: 200)
        }.font(.custom("InriaSans-regular", size: 18))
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
                        Image(systemName: "video.fill")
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
                        Image(systemName: "camera.fill")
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

extension ScreeningReportView {
    var screeningReportViewHeader: some View {
        VStack {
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
                
                NavigationLink(destination:  ScreeningBasicInfoView(session: session)) {
                    Text("Basic Info")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .frame(width: 125, height: 35)
                        .background(Color("ui-commentBackground")).cornerRadius(7)
                        .foregroundColor(.black)
                        .padding(.trailing, 5)
                }
                
            }.padding(.horizontal)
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
            }.padding(.horizontal)
        }.padding(.top, -25)
    }
}

extension ScreeningReportView {
    var assessmentDetails: some View {
        VStack(alignment: .leading) {
           ZStack {
               
                List {
                    Section {
                        ForEach(report.questionResults, id: \.description.prompt) { result in
                            self.question(result)
                        }
                    }.listStyle(PlainListStyle())
                        .sheet(item: self.$showingVideo) { url in
                            VideoPlayer(player: AVPlayer(url: url as URL))
                        }
                    
                }.frame(maxHeight: 640)
                    .font(.inriaSmall)
                    .scrollContentBackground(.hidden)
                    .padding(.top, 35)
                VStack(alignment: .leading) {
                    Text("Assessment Details")
                        .foregroundColor(.gray)
                        .font(.custom("InriaSans-regular", size: 18))
                        .padding(.leading, 10)
                    self.questionHeader
                        .padding(.leading, 10)
                        .frame(maxWidth: 770, maxHeight: 50)
                        .background(Color("ui-commentBackground"))
                        .padding(.bottom, 10)
                        .cornerRadius(10)
                        .padding(.bottom, 585)
                        .padding(.top, -10)
                }
            }
        }
    }
}

extension ScreeningReportView {
    var observationImpressionComments: some View {
        VStack(spacing: 0){
            HStack {
                if observationImpressionOptedOut {
                    Text("Observation + Impression Comments")
                        .font(.custom("InriaSans-regular", size: 18))
                        .foregroundColor(.gray)
                } else {
                    Text("Observation + Impression Comments")
                        .font(.custom("InriaSans-regular", size: 18))
                }
    
                ZStack {
                    Circle()
                        .fill(Color.black)
                        .frame(maxWidth: 15)
                        .padding(.top, 5)
                    Text("i")
                        .bold()
                        .font(.custom("InriaSans-Regular", size: 18))
                        .foregroundColor(.white)
                        .padding(.top, 5)
                    
                }.padding(.leading, 5)
                
                Spacer().frame(maxWidth: 340)
                ScreeningCheckBoxView(isChecked: $observationImpressionOptedOut)
                   
                Text("Opt-out")
                    .font(.custom("InriaSans-Regular", size: 20))
            }.padding(.bottom, 5)
               
            ZStack(alignment: .topLeading) {
                if observationImpressionText.isEmpty {
                    Text("Type here...")
                        .foregroundColor(.gray)
                        .padding(EdgeInsets(top: 8, leading: 4, bottom: 0, trailing: 0))
                }
                TextEditor(text: $observationImpressionText)
                    .font(.custom("InriaSans-Regular", size: 18))
                    .foregroundColor(.primary)
                    .disabled(observationImpressionTextIsSaved)
                  
            }
            .scrollContentBackground(.hidden)
            .frame(width: 767, height: 170)
            .background(Color("ui-commentBackground"))
            .cornerRadius(5)
            .foregroundColor(.blue)
            .disabled(observationImpressionOptedOut)
            .onTapGesture {
                observationImpressionTextIsSaved.toggle()
            }
            
            Button(action: {
                observationImpressionTextIsSaved = true
                presentationMode.wrappedValue.dismiss()
            }) {
                Text("Save")
                    .font(.custom("InriaSans-Regular", size: 36))
                    .foregroundColor(.white)
                    .frame(width: 770, height: 50)
                    .background(Color(red: 153/255, green: 153/255, blue: 153/255))
                    .cornerRadius(10)
            }
            .padding(.top, 10)
            .disabled(observationImpressionOptedOut)
        }.padding(.top, 5)
    }
}

struct ScreeningReportView_Previews: PreviewProvider {
    static var previews: some View {
        let session = ScreeningSession();
        session.loadData(bundleName: "modular")
        return ScreeningReportView(session: session)
    }
}
