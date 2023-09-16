//
//  ScreeningReportView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/20/22.
//

import SwiftUI
import AVKit
import RichTextKit
import PhotosUI


//add functionality to send the report to different places...
struct TestScoresView: View {
   
    @Environment(\.presentationMode) var presentationMode
    @StateObject var session: SessionModel

    private var report: ScreeningReport {
        self.session.report
    }

    @State var ConfigureOrderHasAppeared = false
    
    @State private var questionCount = 0
    
    @State private var showingVideo: URL? = nil;
    @State private var showingPhoto = false
    
    @State private var showingSubmission = false
    
    @State private var searchText = ""
    
    @State private var observationImpressionText = ""
    @State private var observationImpressionTextIsSaved = false
    @State private var observationImpressionOptedOut = false
    
    @State private var showBasicInfo = false
    
    let scoreDisplayMode = ["Default", "By Category"]
    @State var selectedDisplayMode = "Default"
    
    var body: some View {
        ZStack {
            Color.gradientBackground.ignoresSafeArea()
            ScrollView {
                VStack {
                    screeningTestScoresViewHeader
                    Text("Score: \(report.score) out of \(report.questionResults.count)")
                    ByCategory(session: session, displayMode: $selectedDisplayMode)
                    
                    assessmentDetails
                    
                    observationImpressionComments
                }
            }.scrollContentBackground(.hidden)
        }
    }
    
    var questionHeader: some View {
        HStack {
            Text("ID")
            Text("Media")
                .frame(minWidth: 70, alignment: .leading)
            Text("Question")
                .frame(minWidth: 270,  alignment: .leading)
                .padding(.leading, 10)
            Text("Score")
                .frame(width: 60)
                .padding(.leading, 5)
            Text("Category")
                .padding(.leading, 5)
            Text("Notes")
                .frame(minWidth: 60)
                .padding(.leading, 50)
        }.font(.custom("InriaSans-regular", size: 20))
         .bold()
    }
    func question(_ question: ScreeningQuestionReport) -> some View {
        HStack {
            Text((question.index + 1).description)
                .font(.custom("InriaSans-regular", size: 20))
                .padding(.leading, 15)
            HStack {
             //   if let url = question.videoURL {
                    Button {
                     //  showingVideo = url as URL;
                    } label: {
                        Image(systemName: "video.fill")
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(.black)
                            .frame(width: 15, height: 15)
                    }
                // }
           //     if let url = question.photo {
                    Button {
                         showingPhoto = true
                    } label: {
                        Image(systemName: "headphones")
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(.black)
                            .frame(width: 12, height: 12)
                    }
                    .sheet(isPresented: $showingPhoto) {
                      //  Image(uiImage: url)
                    }
                Button {
                        showingPhoto = true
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
                .font(.custom("InriaSans-regular", size: 20))
                .frame(minWidth: 270, maxWidth: .infinity, alignment: .leading)
            Text(question.score ? "1" : "0")
                .frame(width: 60)
//            Text(question.time > question.description.maxTime ? "LATE" : "")
//                .frame(width: 60)
//            Text(question.hints > 0 ? question.hints.description : "")
//                .frame(width: 60)
            Text(question.description.category)
                .font(.custom("InriaSans-regular", size: 17))
                .frame(maxWidth: 100)
             
               
            Text(question.notes)
                .frame(width: 200)
        }
    }
}

extension TestScoresView {
    var screeningTestScoresViewHeader: some View {
        VStack {
            HStack {
                Spacer()
                basicInfoButton
            }.padding(.horizontal)
            HStack {
                Text("Test Scores")
                    .font(.inriaBold)
                Image(systemName: "info.circle.fill")
                    .font(.system(size: 20, weight: .heavy))
            }
            searchBar
        }
    }
}

struct ByCategory: View {
    @StateObject var session: SessionModel

    @State private var selectedIndex = 0
    @Binding var displayMode: String
    let categories = ["Large Object Manipulation", "Stationary", "Locomotion", "Movement", "Grasping", "Visual Motor Integration", "Reflex"]
    var body: some View {
        if displayMode == "By Category" {
            VStack {
                HStack {
                    ArrowButton(direction: .left, action: decrementIndex)
                    Text(categories[selectedIndex])
                        .font(.custom("InriaSans-regular", size: 28))
                    ArrowButton(direction: .right, action: incrementIndex)
                }.padding()
                 .onChange(of: selectedIndex) { index in
                        session.selectedCategory = categories[index]
                    }
                Text("Category Score: ")
                    .font(.custom("InriaSans-regular", size: 24))
            }
        }
    }
        func incrementIndex() {
            selectedIndex = (selectedIndex + 1) % categories.count
        }
        
        func decrementIndex() {
            selectedIndex = (selectedIndex - 1 + categories .count) % categories .count
        }
    }

enum ArrowDirection {
    case left
    case right
}

struct ArrowButton: View {
    let direction: ArrowDirection
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: direction == .left ? "chevron.left" : "chevron.right")
                .font(.title)
                .foregroundColor(.black)
                .padding()
        }
    }
}

extension TestScoresView {
    var assessmentDetails: some View {
        List {
            Section {
                self.questionHeader
                if selectedDisplayMode == "By Category" {
                    ForEach(report.questionResults, id: \.description.id) { result in
                        let promptAgeRangeComponents = result.description.ageRange.split(separator: " to ")
                        if let minAge = Int(promptAgeRangeComponents[0]) {
                            let maxAgeString = promptAgeRangeComponents[1]
                            let maxAgeComponents = maxAgeString.split(separator: " ")
                            if let maxAge = Int(maxAgeComponents[0]) {
                                if result.description.category == session.selectedCategory && minAge <= session.profile.age && session.profile.age <= maxAge {
                                    self.question(result)
                                }
                            }
                        }
                    }
                } else {
                    ForEach(report.questionResults, id: \.description.id) { result in
                        let promptAgeRangeComponents = result.description.ageRange.split(separator: " to ")
                        if let minAge = Int(promptAgeRangeComponents[0]) {
                            let maxAgeString = promptAgeRangeComponents[1]
                            let maxAgeComponents = maxAgeString.split(separator: " ")
                            if let maxAge = Int(maxAgeComponents[0]) {
                                if minAge <= session.profile.age && session.profile.age <= maxAge {
                                    self.question(result)
                                        .onAppear{
                                            questionCount += 1
                                        }
                                }
                            }
                        }
                    }
                }
            } header: {
                    HStack {
                        Text("Assessment Details")
                            .foregroundColor(.gray)
                            .font(.custom("InriaSans-regular", size: 18))
                            .bold()
                            .padding(.leading, 10)
                        Spacer()
                        Text("Total Score: \(report.score)/\(questionCount)")
                                .bold()
                                .foregroundColor(.gray)
                                .font(.custom("InriaSans-regular", size: 18))
                        }
                }.listStyle(PlainListStyle())
                 .sheet(item: self.$showingVideo) { url in
                    VideoPlayer(player: AVPlayer(url: url as URL))
                }
        }.frame(minHeight: 670)
         .font(.inriaSmall)
         .scrollContentBackground(.hidden)
    }
}
extension TestScoresView {
    var observationImpressionComments: some View {
        ScrollView {
            HStack {
                if observationImpressionOptedOut {
                    Text("Observation & Impression Comments")
                        .font(.custom("InriaSans-regular", size: 20))
                        .foregroundColor(.gray)
                        .bold()
                } else {
                    Text("Observation & Impression Comments")
                        .font(.custom("InriaSans-regular", size: 20))
                        .bold()
                }
                Image(systemName: "info.circle.fill")
                
                Spacer()
                
                OptOutButtonViewModel(isChecked: $observationImpressionOptedOut)
            }
            .padding(.horizontal)
               
            VStack {
                ImagePickerView()
                    .disabled(observationImpressionOptedOut)
                
                // Rich text window editor
                RichTextWindow.editor.view
            }
            .navigationViewStyle(.stack)
            .disabled(observationImpressionOptedOut)
            .padding(.horizontal)
            
            HStack{
                saveButton
                nextButton
            }.padding(.top, 10)
             .disabled(observationImpressionOptedOut)
        }
    }
}

extension TestScoresView {
    var searchBar: some View{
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
                .fill(Color.black.opacity(0.2))
               // .fill(Color("ui-commentBackground").opacity(1))
            )
            Spacer()
            HStack {
                Picker("Categories", selection: $selectedDisplayMode) {
                    ForEach(scoreDisplayMode, id: \.self) {
                        Text("\($0)")
                    }
                }.pickerStyle(.segmented).cornerRadius(10)
                 .colorMultiply(.orange)
                 .frame(width: 280)
            }.padding(8)
        }.padding(.horizontal)
    }
}
extension TestScoresView {
    var basicInfoButton: some View{
        NavigationLink(destination:  BasicInfoView(session: session)) {
            HStack{
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .frame(width: 25, height: 25, alignment: .center)
                    .foregroundColor(.black)
                Text("Basic Info")
                    .font(.custom("InriaSans-Regular", size: 20))
                    .bold()
                    .foregroundColor(.black)
                    .padding(.trailing, 5)
                Image(systemName: "chevron.right")
                
            }
            .frame(width: 180, height: 50, alignment: .center)
                .background(Color(.gray).opacity(0.25))
                .cornerRadius(30)
        }
    }
}

extension  TestScoresView {
    var saveButton: some View{
        Button(action: {
            observationImpressionTextIsSaved = true
            presentationMode.wrappedValue.dismiss()
           
        }) {
            HStack{
                Text("Save")
                    .font(.custom("InriaSans-Regular", size: 36))
                    .foregroundColor(.white)
                    .padding()
                if observationImpressionTextIsSaved {
                    Image(systemName: "checkmark")
                        .font(.custom("InriaSans-Regular", size: 30))
                        .foregroundColor(Color("ui-background"))
                }
                
            }
            .frame(width: 500, height: 50)
            .background(Color(red: 153/255, green: 153/255, blue: 153/255))
            .cornerRadius(30)
        }
    }
}

extension  TestScoresView {
    var nextButton: some View{
        NavigationLink(destination: ReportMenuView(session: session)) {
            HStack{
                Spacer()
                Spacer()
                Text("Next")
                    .font(.custom("InriaSans-Regular", size: 36))
                    .foregroundColor(.white)
                    
               Spacer()
                Image(systemName: "chevron.right")
                    .font(.custom("InriaSans-Regular", size: 25))
                    .foregroundColor(.white)
                    .padding(.trailing, 20)
            }
            .frame(width: 200, height: 50)
            .background(Color("AccentColor"))
            .cornerRadius(30)
            
        }
    }
}
struct TestScoresView_Previews: PreviewProvider {
    static var previews: some View {
        let session = SessionModel();
        session.loadData(bundleName: "modular")
        return TestScoresView(session: session)
    }
}


////
////  ReportView.swift
////  MiddlePages
////
////  Created by Manu Bhat on 11/20/22.
////
//
//import SwiftUI
//import AVKit
//
//
////add functionality to send the report to different places...
//struct ReportView: View {
//
//    @Environment(\.presentationMode) var presentationMode
//    @StateObject var session: SessionModel
//
//    private var report: ScreeningReport {
//        self.session.report
//    }
//
//    @State private var showingVideo: URL? = nil;
//    @State private var showingPhoto = false
//
//    @State private var showingSubmission = false
//
//    @State private var searchText = ""
//
//    @State private var observationImpressionText = ""
//    @State private var observationImpressionTextIsSaved = false
//    @State private var observationImpressionOptedOut = false
//
//    @State private var showBasicInfo = false
//
//    let categories = ["Default", "A category at a time"]
//    @State private var selectedCategory = "Default"
//
//    var body: some View {
//        ZStack {
//            Color.background.ignoresSafeArea()
//                VStack{
//                    ReportViewHeader
//
//                    assessmentDetails
//
//                    observationImpressionComments
//                }.padding()
//        }
//    }
//
//    var questionHeader: some View {
//        HStack {
//            Text("ID")
//            Text("Media")
//                .frame(width: 70, alignment: .leading)
//                .padding(.leading, 10)
//            Text("Question")
//                .frame(maxWidth: 220,  alignment: .leading)
//            Text("Score")
//                .frame(width: 60)
//            Text("Late")
//                .frame(width: 60)
//            Text("Hints")
//                .frame(width: 60)
//            Text("Notes")
//                .frame(width: 200)
//        }.font(.custom("InriaSans-regular", size: 18))
//    }
//
//    func subjectiveQuestion(_ question: ScreeningSubjectiveQuestion) -> some View {
//        Text("\(question.title): \(Int(question.answer))")
//    }
//
//    func question(_ question: ScreeningQuestionReport) -> some View {
//        HStack {
//            Text((question.index + 1).description)
//            HStack {
//             //   if let url = question.videoURL {
//                    Button {
//                       // showingVideo = url as URL;
//                    } label: {
//                        Image(systemName: "video.fill")
//                            .resizable()
//                            .scaledToFit()
//                            .foregroundColor(.black)
//                            .frame(width: 15, height: 15)
//                    }
//
//       //         }
//           //     if let url = question.photo {
//                    Button {
//                        //    showingPhoto = true
//                    } label: {
//                        Image(systemName: "headphones")
//                            .resizable()
//                            .scaledToFit()
//                            .foregroundColor(.black)
//                            .frame(width: 12, height: 12)
//                    }
//                    .sheet(isPresented: $showingPhoto) {
//                    //    Image(uiImage: url)
//                    }
//                Button {
//                        //    showingPhoto = true
//                    } label: {
//                        Image(systemName: "camera.fill")
//                            .resizable()
//                            .scaledToFit()
//                            .foregroundColor(.black)
//                            .frame(width: 15, height: 15)
//                    }
//                    .sheet(isPresented: $showingPhoto) {
//                    //    Image(uiImage: url)
//                    }
//          //      }
//            }
//            .frame(width: 60)
//            .padding(.horizontal)
//
//
//            Text(question.description.prompt)
//                .fontWeight(.bold)
//                .frame(minWidth: 200, maxWidth: .infinity, alignment: .leading)
//
//            Text(question.score ? "1" : "0")
//                .frame(width: 60)
//            Text(question.time > question.description.maxTime ? "LATE" : "")
//                .frame(width: 60)
//            Text(question.hints > 0 ? question.hints.description : "")
//                .frame(width: 60)
//            Text(question.notes)
//                .frame(width: 200)
//        }
//    }
//}
//
//extension ReportView {
//    var ReportViewHeader: some View {
//        VStack {
//            HStack {
//                Text("Test Scores")
//                    .font(.custom("InriaSans-Regular", size: 36))
//                ZStack {
//                    Circle()
//                        .fill(Color.orange)
//                        .frame(maxWidth: 20)
//                        .padding(.top, 5)
//                    Text("i")
//                        .bold()
//                        .font(.custom("InriaSans-Regular", size: 18))
//                        .foregroundColor(.white)
//                        .padding(.top, 5)
//
//                }.padding(.leading, 5)
//                Spacer()
//
//                NavigationLink(destination:  BasicInfoView(session: session)) {
//                    Text("Basic Info")
//                        .font(.custom("InriaSans-Regular", size: 24))
//                        .frame(width: 125, height: 35)
//                        .background(Color("ui-commentBackground")).cornerRadius(7)
//                        .foregroundColor(.black)
//                        .padding(.trailing, 5)
//                }
//
//            }.padding(.horizontal)
//            HStack {
//                HStack() {
//                    Image(systemName: "magnifyingglass")
//                        .foregroundColor(.gray)
//
//                    TextField("Search", text: $searchText)
//                        .foregroundColor(.primary)
//
//                    if !searchText.isEmpty {
//                        Button(action: {
//                            searchText = ""
//                        }) {
//                            Image(systemName: "xmark.circle.fill")
//                                .foregroundColor(.gray)
//                        }
//                    }
//                }
//                .padding(8)
//                .frame(maxWidth: 250, maxHeight: 30)
//                .background(RoundedRectangle(cornerRadius: 10)
//                    .fill(Color("ui-commentBackground").opacity(1))
//                )
//                Spacer()
//                HStack {
//                    Picker("Categories", selection: $selectedCategory) {
//                        ForEach(categories, id: \.self) {
//                            Text("\($0)")
//                        }
//                    }.pickerStyle(.segmented).cornerRadius(10)
//                     .colorMultiply(.orange)
//                     .frame(width: 280)
//                }.padding(8)
//            }.padding(.horizontal)
//        }.padding(.top, -25)
//    }
//}
//
//extension ReportView {
//    var assessmentDetails: some View {
//        VStack(alignment: .leading) {
//           ZStack {
//
//                List {
//                    Section {
//                        ForEach(report.questionResults, id: \.description.prompt) { result in
//                            self.question(result)
//                        }
//                    }.listStyle(PlainListStyle())
//                        .sheet(item: self.$showingVideo) { url in
//                            VideoPlayer(player: AVPlayer(url: url as URL))
//                        }
//
//                }.frame(maxHeight: 640)
//                    .font(.inriaSmall)
//                    .scrollContentBackground(.hidden)
//                    .padding(.top, 35)
//                VStack(alignment: .leading) {
//                    Text("Assessment Details")
//                        .foregroundColor(.gray)
//                        .font(.custom("InriaSans-regular", size: 18))
//                        .padding(.leading, 10)
//                    self.questionHeader
//                        .padding(.leading, 10)
//                        .frame(maxWidth: 770, maxHeight: 50)
//                        .background(Color("ui-commentBackground"))
//                        .padding(.bottom, 10)
//                        .cornerRadius(10)
//                        .padding(.bottom, 585)
//                        .padding(.top, -10)
//                }
//            }
//        }
//    }
//}
//
//extension ReportView {
//    var observationImpressionComments: some View {
//        VStack(spacing: 0){
//            HStack {
//                if observationImpressionOptedOut {
//                    Text("Observation + Impression Comments")
//                        .font(.custom("InriaSans-regular", size: 18))
//                        .foregroundColor(.gray)
//                } else {
//                    Text("Observation + Impression Comments")
//                        .font(.custom("InriaSans-regular", size: 18))
//                }
//
//                ZStack {
//                    Circle()
//                        .fill(Color.black)
//                        .frame(maxWidth: 15)
//                        .padding(.top, 5)
//                    Text("i")
//                        .bold()
//                        .font(.custom("InriaSans-Regular", size: 18))
//                        .foregroundColor(.white)
//                        .padding(.top, 5)
//
//                }.padding(.leading, 5)
//
//                Spacer().frame(maxWidth: 340)
//
//                OptOutButtonViewModel(isChecked: $observationImpressionOptedOut)
//
//            }.padding(.bottom, 5)
//
//            ZStack(alignment: .topLeading) {
//                if observationImpressionText.isEmpty {
//                    Text("Type here...")
//                        .foregroundColor(.gray)
//                        .padding(EdgeInsets(top: 8, leading: 4, bottom: 0, trailing: 0))
//                }
//                TextEditor(text: $observationImpressionText)
//                    .font(.custom("InriaSans-Regular", size: 18))
//                    .foregroundColor(.primary)
//                    .disabled(observationImpressionTextIsSaved)
//
//            }
//            .scrollContentBackground(.hidden)
//            .frame(width: 767, height: 170)
//            .background(Color("ui-commentBackground"))
//            .cornerRadius(5)
//            .foregroundColor(.blue)
//            .disabled(observationImpressionOptedOut)
//            .onTapGesture {
//                observationImpressionTextIsSaved.toggle()
//            }
//
//            Button(action: {
//                observationImpressionTextIsSaved = true
//                presentationMode.wrappedValue.dismiss()
//            }) {
//                Text("Save")
//                    .font(.custom("InriaSans-Regular", size: 36))
//                    .foregroundColor(.white)
//                    .frame(width: 770, height: 50)
//                    .background(Color(red: 153/255, green: 153/255, blue: 153/255))
//                    .cornerRadius(10)
//            }
//            .padding(.top, 10)
//            .disabled(observationImpressionOptedOut)
//        }.padding(.top, 5)
//    }
//}
//
//struct ReportView_Previews: PreviewProvider {
//    static var previews: some View {
//        let session = SessionModel();
//        session.loadData(bundleName: "modular")
//        return ReportView(session: session)
//    }
//}
