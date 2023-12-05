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
@MainActor
struct TestScoresView: View {
   
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var sessionViewModel: SessionViewModel
    
    private var report: ScreeningReport? {
       return self.sessionViewModel.report
    }
        

    @State var ConfigureOrderHasAppeared = false
    
    @State private var questionCount = 0
    
    @State private var showingVideo: URL? = nil;
    @State private var showingPhoto = false
    
    @State private var showingSubmission = false
    
    @State private var searchText = ""
    
    // patient profile button at the top
    @State private var showBasicInfo = false
    
    let scoreDisplayMode = ["Default", "By Category"]
    @State var selectedDisplayMode = "Default"
    @State var selectedIndex = 0
    
    // temporary values and variables for test score diagram
    @State var scoreValue: Float = 0.0
    @State var skippedValue: Float = 0.0
    @State var incorrectValue: Float = 0.0
    
    // for info button
    @State private var isPopoverPresented = false

    @State private var videoHighlight = false
    @State private var photoHighlight = false
    @State private var audioHighlight = false
    
    var body: some View {
        ZStack {
            Color.gradientBackground.ignoresSafeArea()
            ScrollView {
                VStack {
                    
                    screeningTestScoresViewHeader
                   
                    ByCategory(selectedIndex: $selectedIndex, displayMode: $selectedDisplayMode)
                    
                    assessmentDetails
                    
                    observationImpressionComments
                    
                    HStack{
                           saveButton
                           nextButton
                       }.padding(.top, 10)
                }
            }.scrollContentBackground(.hidden)
        }
    }
    
    var questionHeader: some View {
        HStack {
            Text("ID")
                .frame(width: 30, alignment: .center)
            Text("Media")
                .frame(width: 70, alignment: .center)
                .padding(.horizontal)
            Text("Question/Task")
                .frame(width: 320, alignment: .center)
                .padding(.horizontal)
            Text("P/R/OT")
                .frame(width: 100, alignment: .center)
                .padding(.horizontal)
            
            if selectedDisplayMode == "Default" {
                Text("Category")
                    .frame(width: 80, alignment: .center)
                    .padding(.horizontal)
            }
            
            Text("Score")
                .frame(width: 50, alignment: .center)
                .padding(.horizontal)
            Text("Notes")
                .frame(alignment: .center)
                .padding(.horizontal)
            
        }
        .font(.custom("InriaSans-regular", size: 20))
        .bold()
    }
    
    func question(_ question: ScreeningQuestionReport) -> some View {
        
        HStack {
            Text(question.description.id)
                .font(.custom("InriaSans-regular", size: 20))
                .frame(width: 30)
            
            HStack {
                Button {
                    if sessionViewModel.activeReport.videoURL != nil {
                        videoHighlight = true
                    }
                } label: {
                    Image(systemName: "video.fill")
                        .resizable()
                        .scaledToFit()
                        .foregroundColor(.black)
                        .frame(width: 15, height: 15)
                        .padding(5)
                        .background(videoHighlight ? Color.white : .clear)
                        .cornerRadius(5)
                }

                Button {
                    if sessionViewModel.activeReport.photo != nil {
                        photoHighlight = true
                    }
                } label: {
                    Image(systemName: "camera.fill")
                        .resizable()
                        .scaledToFit()
                        .foregroundColor(.black)
                        .frame(width: 15, height: 15)
                        .padding(5)
                        .background(photoHighlight ? Color.white : .clear)
                        .cornerRadius(5)
                }
                .sheet(isPresented: $showingPhoto) {
                //    Image(uiImage: url)
                }
            }
            .frame(width: 70, alignment: .center)
            .padding(.horizontal)
            
         
            Text(question.description.question)
                .font(.custom("InriaSans-regular", size: 20))
                .frame(width: 320, alignment: .leading)
                .padding(.horizontal)
            
            if question.time > 60 {
                let minsOT = Int(question.time - 60) / 60
                let secsOT = Int(question.time - 60) % 60
                
                Text("\(String(question.prompts)) / \(String(question.repeats)) / \(String(format: "%d:%02d", minsOT, secsOT))")
                    .font(.custom("InriaSans-regular", size: 17))
                    .frame(width: 100, alignment: .center)
                    .padding(.horizontal)
            } else {
                Text("\(String(question.prompts)) / \(String(question.repeats)) / ")
                    .font(.custom("InriaSans-regular", size: 17))
                    .frame(width: 100, alignment: .center)
                    .padding(.horizontal)
            }
               
            if selectedDisplayMode == "Default" {
                Text(question.description.category)
                    .font(.custom("InriaSans-regular", size: 17))
                    .frame(width: 80, alignment: .center)
                    .padding(.horizontal)
            }
            
            Text(question.score ? "1" : "0")
                .font(.custom("InriaSans-regular", size: 20))
                .frame(width: 50, alignment: .center)
                .padding(.horizontal)
            
            Text(question.notes)
                .font(.custom("InriaSans-regular", size: 17))
                .frame(alignment: .center)
                .padding(.horizontal)
        }
//        .listRowBackground(question.score ? Color(uiColor: UIColor(red: 0.00, green: 0.50, blue: 0.00, alpha: 0.15)) : Color(uiColor: UIColor(red: 0.97, green: 0.51, blue: 0.08, alpha: 0.15)))
        .listRowBackground((question.status == 1) ? Color(uiColor: UIColor(red: 0.00, green: 0.50, blue: 0.00, alpha: 0.15)) : ((question.status == 0) ? Color(uiColor: UIColor(red: 0.50, green: 0.50, blue: 0.50, alpha: 0.15)) : Color(uiColor: UIColor(red: 0.97, green: 0.51, blue: 0.08, alpha: 0.15))))
        
    }
}

extension TestScoresView {
    var screeningTestScoresViewHeader: some View {
        VStack {
            Spacer()
                .frame(height: 30.0)
            HStack {
                Spacer()
                basicInfoButton
            }.padding(.horizontal)
            VStack {
                Text("Test Scores")
                    .font(.inriaBold)
                Text("Up-to-Date Overview of Results. This Chart will Appear in the Final Report.")
                    .font(.inriaBoldSubtitle)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .frame(width: 650)
                
            }
            TotalScoreView().environmentObject(sessionViewModel)
                .padding(.bottom, 50)
            VStack{
                Text("Detailed Results")
                    .font(.inriaBoldSubtitle)
                    .foregroundColor(.gray)
            }
           
            searchBar
        }
    }
}

struct ByCategory: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel

    let categories = ["Large Object Manipulation", "Stationary", "Locomotion", "Movement", "Grasping", "Visual Motor Integration", "Reflex"]
    @Binding var selectedIndex: Int
    @Binding var displayMode: String
    var body: some View {
        if displayMode == "By Category" {
            VStack {
                HStack {
                    ArrowButton(direction: .left, action: decrementIndex)
                    Text(categories[selectedIndex])
                        .font(.custom("InriaSans-regular", size: 28))
                        .frame(width: 400)
                    ArrowButton(direction: .right, action: incrementIndex)
                }.padding()
                 .onChange(of: selectedIndex) { index in
                        sessionViewModel.selectedCategory = categories[index]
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
                    if let report = report {
                        ForEach(report.questionResults, id: \.description.id) { result in
                            let promptAgeRangeComponents = result.description.ageRange.split(separator: " to ")
                            if let minAge = Int(promptAgeRangeComponents[0]) {
                                let maxAgeString = promptAgeRangeComponents[1]
                                let maxAgeComponents = maxAgeString.split(separator: " ")
                                if let maxAge = Int(maxAgeComponents[0]) {
                                    if result.description.category == sessionViewModel.selectedCategory && minAge <= sessionViewModel.profile.age && sessionViewModel.profile.age <= maxAge {
                                        self.question(result)
                                    }
                                }
                            }
                        }
                    }
                } else {
                    if let report = report {
                        ForEach(report.questionResults, id: \.description.id) { result in
                            let promptAgeRangeComponents = result.description.ageRange.split(separator: " to ")
                            if let minAge = Int(promptAgeRangeComponents[0]) {
                                let maxAgeString = promptAgeRangeComponents[1]
                                let maxAgeComponents = maxAgeString.split(separator: " ")
                                if let maxAge = Int(maxAgeComponents[0]) {
                                    if minAge <= sessionViewModel.profile.age && sessionViewModel.profile.age <= maxAge {
                                        self.question(result)
                                    }
                                }
                            }
                        }
                    }
                }
            } header: {
                VStack{
                    HStack {
                        Text("Assessment Details")
                            .foregroundColor(.gray)
                            .font(.custom("InriaSans-regular", size: 18))
                            .bold()
                            .padding(.leading, 10)
                    }
                }
            }
            .listStyle(PlainListStyle())
            .sheet(item: self.$showingVideo) { url in
                    VideoPlayer(player: AVPlayer(url: url as URL))
            }
        }.frame(minHeight: 670)
         .font(.inriaSmall)
         .scrollContentBackground(.hidden)
    }
}
extension TestScoresView {
    var observationImpressionComments: some View{
        VStack {
            HStack {
                if selectedDisplayMode == "Default" {
                    if sessionViewModel.observationImpressionCommentsIsOptedOut {
                        Text("Observation & Impression Comments")
                            .font(.custom("InriaSans-bold", size: 26))
                            .foregroundColor(.gray)
                    } else {
                        Text("Observation & Impression Comments")
                            .font(.custom("InriaSans-bold", size: 26))
                    }
                } 
                else {
                    switch selectedIndex {
                    case 0:
                        if sessionViewModel.largeObjectManipulationCommentsIsOptedOut {
                            Text("Large Object Manipulation Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                                .foregroundColor(.gray)
                        } else {
                            Text("Large Object Manipulation Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                        }
                    case 1:
                        if sessionViewModel.stationaryCommentsIsOptedOut {
                            Text("Stationary Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                                .foregroundColor(.gray)
                        } else {
                            Text("Stationary Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                        }
                    case 2:
                        if sessionViewModel.locomotionCommentsIsOptedOut {
                            Text("Locomotion Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                                .foregroundColor(.gray)
                        } else {
                            Text("Locomotion Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                        }
                    case 3:
                        if sessionViewModel.movementCommentsIsOptedOut {
                            Text("Movement Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                                .foregroundColor(.gray)
                        } else {
                            Text("Movement Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                        }
                    case 4:
                        if sessionViewModel.graspingCommentsIsOptedOut {
                            Text("Grasping Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                                .foregroundColor(.gray)
                        } else {
                            Text("Grasping Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                        }
                    case 5:
                        if sessionViewModel.visualMotorIntegrationCommentsIsOptedOut {
                            Text("Visual Motor Integration Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                                .foregroundColor(.gray)
                        } else {
                            Text("Visual Motor Integration Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                        }
                    case 6:
                        if sessionViewModel.reflexCommentsIsOptedOut {
                            Text("Reflex Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                                .foregroundColor(.gray)
                        } else {
                            Text("ReflexComments")
                                .font(.custom("InriaSans-bold", size: 26))
                        }
                    default:
                        if sessionViewModel.observationImpressionCommentsIsOptedOut {
                            Text("Observation & Impression Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                                .foregroundColor(.gray)
                        } else {
                            Text("Observation & Impression Comments")
                                .font(.custom("InriaSans-bold", size: 26))
                        }
                    }
                }
                
                HStack{
                    Button(action: {
                        isPopoverPresented.toggle()
                    }) {
                        Image(systemName: "info.circle.fill")
                            .font(.system(size: 18))
                            .foregroundColor(.black)
                            .padding(.top, 40)
                    }
                    .popover(isPresented: $isPopoverPresented, content: {
                        VStack{
                            Text("In the Following Text Box, Please Type Any Additional Notes You Would Like to Include in Your Final Report. Please Note, This is Not the Only Comment Box. The Remaining Sections Include Additional Boxes You may Choose to Complete.")
                                .font(.inriaSmall)
                                .bold()
                                .foregroundColor(.white)
                                .multilineTextAlignment(.leading)
                                .padding()
                        }.frame(width:600, height: 100)
                            .background(Color.black)
                    })
                }
                
                Spacer()
                
                
                if report != nil {
                    OptOutButtonViewModel(isChecked: $sessionViewModel.observationImpressionCommentsIsOptedOut)
                }
            }.padding(.horizontal)
            
            if selectedDisplayMode == "Default" {
                // Create a RichTextEditor entity here
                VStack {
                    ImagePickerView()
                        .disabled(sessionViewModel.observationImpressionCommentsIsOptedOut)
                    // Rich text window editor
                    EditorScreen(element: "observationImpressionComments", text: sessionViewModel.observationImpressionText, mutableString: sessionViewModel.observationImpressionText)
                }
                .navigationViewStyle(.stack)
                .disabled(sessionViewModel.observationImpressionCommentsIsOptedOut)
                .padding(.horizontal)
            } else {
                VStack {
                    ImagePickerView()
                        .disabled(sessionViewModel.observationImpressionCommentsIsOptedOut)
                    
                    switch selectedIndex {
                    case 0:
                        EditorScreen(element: "largeObjectManipulationComments", text: sessionViewModel.largeObjectManipulationText, mutableString: sessionViewModel.largeObjectManipulationText)
                    case 1:
                        EditorScreen(element: "stationaryComments", text: sessionViewModel.stationaryText, mutableString: sessionViewModel.stationaryText)
                    case 2:
                        EditorScreen(element: "locomotionComments", text: sessionViewModel.locomotionText, mutableString: sessionViewModel.locomotionText)
                    case 3:
                        EditorScreen(element: "movementComments", text: sessionViewModel.movementText, mutableString: sessionViewModel.movementText)
                    case 4:
                        EditorScreen(element: "graspingComments", text: sessionViewModel.graspingText, mutableString: sessionViewModel.graspingText)
                    case 5:
                        EditorScreen(element: "visualMotorIntegrationComments", text: sessionViewModel.visualMotorIntegrationText, mutableString: sessionViewModel.visualMotorIntegrationText)
                    case 6:
                        EditorScreen(element: "reflexComments", text: sessionViewModel.reflexText, mutableString: sessionViewModel.reflexText)
                    default:
                        EditorScreen(element: "observationImpressionComments", text: sessionViewModel.observationImpressionText, mutableString: sessionViewModel.observationImpressionText)
                    }
                }
                .navigationViewStyle(.stack)
                .disabled(sessionViewModel.observationImpressionCommentsIsOptedOut)
                .padding(.horizontal)
            }
        }
    }
}

struct InfoPopover: View{
    var body: some View{
        Text("In the Following Text Box, Please Type Any Additional Notes You Would Like to Include in Your Final Report. Please Note, This is Not the Only Comment Box. The Remaining Sections Include Additional Boxes You may Choose to Complete.")
                .font(.inriaSmall)
                .bold()
                .foregroundColor(.gray)
                .multilineTextAlignment(.leading)
                .padding()
    }
}

extension TestScoresView {
    var searchBar: some View{
            HStack {
                HStack {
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
        NavigationLink(destination:  BasicInfoView().environmentObject(sessionViewModel)) {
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
                .cornerRadius(10)
        }
    }
}

extension  TestScoresView {
    var saveButton: some View{
        Button(action: {
            sessionViewModel.observationImpressionCommentsTextIsSaved = true
            presentationMode.wrappedValue.dismiss()
           
        }) {
            HStack{
                Text("Save")
                    .font(.custom("InriaSans-Regular", size: 36))
                    .foregroundColor(.white)
                    .padding()
                if sessionViewModel.observationImpressionCommentsTextIsSaved {
                    Image(systemName: "checkmark")
                        .font(.custom("InriaSans-Regular", size: 30))
                        .foregroundColor(Color("ui-background"))
                }
                
            }
            .frame(width: 500, height: 50)
            .background(Color(red: 153/255, green: 153/255, blue: 153/255))
            .cornerRadius(10)
        }
    }
}

extension  TestScoresView {
    var nextButton: some View{
        NavigationLink(destination: ReportMenuView()) {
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
            .cornerRadius(10)
            
        }
    }
}


// test scores chart
struct animationScore: View {
    @Binding var score: Float
    @Binding var skipped: Float
    @Binding var incorrect: Float

    var body: some View{
        
        let scorePercentage = score / (score + skipped + incorrect) * 100
        let scoreString = String(format: "%.0f", scorePercentage)

        ZStack{
            Circle()
                .stroke(lineWidth: 20.0)
                .opacity(0.20)
                .foregroundColor(Color.white)
            VStack{
                Text("\(scoreString)%")
                    .font(.custom("InriaSans-Regular", size: 45))
            }
            
            // correct
            Circle()
                .trim(from: 0.02, to: CGFloat(Double(score / (score + skipped + incorrect))))
                .stroke(style: StrokeStyle(lineWidth: 12.0, lineCap: .round, lineJoin: .round))
                .foregroundColor(Color.forestGreen)
                .rotationEffect(Angle(degrees: 270))
                .animation(.easeInOut(duration: 2.0), value: score / (score + skipped + incorrect))
            
            Circle()
                .trim(from: CGFloat(Double(score / (score + skipped + incorrect)) + 0.01), to: CGFloat(Double(score / (score + skipped + incorrect)) + 0.02))
                .stroke(style: StrokeStyle(lineWidth: 12.0, lineCap: .round, lineJoin: .round))
                .foregroundColor(Color.clear)
            
            // skipped
            Circle()
                .trim(from: CGFloat(Double(score / (score + skipped + incorrect)) + 0.03), to: CGFloat(Double((score + skipped) / (score + skipped + incorrect))))
                .stroke(style: StrokeStyle(lineWidth: 12.0, lineCap: .round, lineJoin: .round))
                .foregroundColor(Color.gray)
                .rotationEffect(Angle(degrees: 270))
                .animation(.easeInOut(duration: 2.0), value: skipped / (score + skipped + incorrect))
            
            Circle()
                .trim(from: CGFloat(Double((score + skipped) / (score + skipped + incorrect)) + 0.02), to: CGFloat(Double((score + skipped) / (score + skipped + incorrect)) + 0.02))
                .stroke(style: StrokeStyle(lineWidth: 12.0, lineCap: .round, lineJoin: .round))
                .foregroundColor(Color.clear)
                        
            
            // incorrect
            Circle()
                .trim(from: CGFloat(Double((score + skipped) / (score + skipped + incorrect))+0.03), to: 0.99)
                .stroke(style: StrokeStyle(lineWidth: 12.0, lineCap: .round, lineJoin: .round))
                .foregroundColor(Color.red)
                .rotationEffect(Angle(degrees: 270))
                .animation(.easeInOut(duration: 2.0), value: skipped / (score + skipped + incorrect))

                }
            }
        }
 
struct TotalScoreView: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel
    
    @State var scoreValue: Float = 0.0
    @State var skippedValue: Float = 0.0
    @State var incorrectValue: Float = 0.0
    
    @State var correct = 0.0
    @State var incorrect = 0.0
    @State var skip = 0.0
    
    var body: some View{
        VStack{
            HStack {
                Text("Total Score")
                    .font(.custom("InriaSans-Regular", size: 30))
                    .bold()
                    .padding()
            }
            HStack {
                animationScore(score: self.$scoreValue, skipped: self.$skippedValue, incorrect: self.$incorrectValue)
                    .frame(width: 160.0, height: 160.0)
                    .padding(20)
                    .onAppear(){
                        
                        scoreValue = 0.0
                        skippedValue = 0.0
                        incorrectValue = 0.0
                        
                        for (_, value) in sessionViewModel.correct {
                            if value == 1 {
                                scoreValue += 1
                            }
                        }
                        
                        for (_, value) in sessionViewModel.skip {
                            if value == 1 {
                                skippedValue += 1
                            }
                        }
                        
                        for (_, value) in sessionViewModel.incorrect {
                            if value == 1 {
                                incorrectValue += 1
                            }
                        }
                    }
                
                VStack{
                    HStack {
                        Text("Total:")
                            .padding()
                            .font(.inria)
                        Text("\(Int(scoreValue + skippedValue + incorrectValue))")
                        // convert float to int for display
                            .font(.inria)
                    }
                    .padding(.bottom, -30)
                    .frame(width: 230, alignment: .leading)
                    HStack{
                        Rectangle()
                            .cornerRadius(5)
                            .foregroundColor(Color.forestGreen)
                            .frame(width: 20, height: 20)
                        Text("Correct:")
                            .padding()
                            .font(.inria)
                        Text("\(Int(scoreValue))")
                        // convert float to int for display
                            .font(.inria)
                    }
                    .padding(.bottom, -30)
                    .frame(width: 300, alignment: .leading)
                    
                    HStack{
                        Rectangle()
                            .cornerRadius(5)
                            .foregroundColor(Color.red)
                            .frame(width: 20, height: 20)
                        Text("Incorrect:")
                            .padding()
                            .font(.inria)
                        Text("\(Int(incorrectValue))")
                        // convert float to int for display
                            .font(.inria)
                    }
                    .padding(.bottom, -30)
                    .frame(width: 300, alignment: .leading)
                    
                    HStack{
                        Rectangle()
                            .cornerRadius(5)
                            .foregroundColor(Color.gray)
                            .frame(width: 20, height: 20)
                        Text("Skipped:")
                            .padding()
                            .font(.inria)
                        Text("\(Int(skippedValue))")
                            .font(.inria)
                    }
                    .frame(width: 300, alignment: .leading)
                }
            }
            if scoreValue / (scoreValue + skippedValue + incorrectValue) * 100 >= 80 {
                Text("Pass") // Display "Pass" when score is 80% or higher
                    .font(.custom("InriaSans", size: 48))
              
            } else {
                Text("Needs Improvement") // Display "Needs Improvement" when score is less than 80%
                    .font(.custom("InriaSans", size: 48))
            }
        }
    }
}

#Preview {
        TestScoresView()
            .environmentObject(SessionViewModel())
}

