//
//  ScreeningSubjectiveView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/26/22.
//

import SwiftUI


struct ScreeningSubjectiveView: View {
    @StateObject var session: ScreeningSession
    
    @State private var sliderValue = 1.0
 
    
    @State private var matchingResults = 13
    @State private var showSearchResults = false
    @State private var scrollTarget: CGFloat? = nil
    
    
   
    
    @State private var selectedMood = "Select Mood"
    @State private var selectedAge1 = "0"
    @State private var selectedAge2 = "10"
    @State private var selectedTotalScore1 = 10
    @State private var selectedTotalScore2 = 25
    
    let currentRatingValues = ["N/A","1","2","3","4","5","6","7","8","9","10"]
    
    let ageRange1: [String] = ["0","1","2","3","4","5","6","7","8","9","10"]
    let ageRange2: [String] = ["0","1","2","3","4","5","6","7","8","9","10","11+"]
    
    let totalScore1 = Array(0...99).map { Int($0) }
    let totalScore2 = Array(0...100).map { Int($0) }
    
    @State var selectShirtColor = "Select Shirt Color"
    let moods = ["Happy", "Neutral", "Nervous", "Confident", "Sad", "Angry", "Excited", "Tired"]
    let shirtColors = ["Red", "Blue", "Green", "Yellow", "Orange", "Pink", "Purple", "White", "Black", "Gray"]
    
    
    @State private var comments = ""
    @State private var ageRange = ""
    
    @State private var worst3CategoriesIsChecked = false
    @State private var worst3CategoriesOrderIsChecked = false
    @State private var worstCategoriesIsChecked = false
    @State private var ageRangeIsChecked = false
    @State private var locationIsChecked = false
    @State private var previousReportIsChecked = false
    @State private var screeningNameIsChecked = false
    @State private var totalScoreIsChecked = false
    @State private var assessmentNameIsChecked = false
    @State private var interventionIsChecked = false
    
    @State private var naToggle = false
    
   
    
    func slider(for question: Binding<ScreeningSubjectiveQuestion>) -> some View {
        VStack {
  
            HStack {
                Text("\(question.wrappedValue.title)")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.custom("InriaSans-Regular", size: 26))
                
                    Spacer()
                
                Toggle(isOn: question.notApplicable) {
                        Text("N/A")
                            .font(.custom("InriaSans-Regular", size: 20))
                }.frame(width: 90)
                 .padding(.trailing, 30)
                 .tint(Color(.gray))
        
            }.frame(width: 720)
            
            HStack {
                VStack(alignment: .leading) {
                    HStack(spacing: 0) {
                        ForEach(1..<11) { i in
                            VStack(alignment: .leading) {
                                HStack(spacing: 0) {
                                        Capsule()
                                            .fill(.green)
                                            .frame(width: 2, height: 60)
                                    
                                    if i < 10 {
                                        if i == 1 {
                                            Rectangle()
                                                .fill(.black)
                                                .frame(width: 75, height: 3)
                                        } else if i > 1 && i < 5  {
                                            Rectangle()
                                                .fill(.red)
                                                .frame(width: 75, height: 3)
                                        } else if i >= 5 && i < 8 {
                                            Rectangle()
                                                .fill(.yellow)
                                                .frame(width: 75, height: 3)
                                        } else if i >= 8 {
                                            Rectangle()
                                                .fill(.green)
                                                .frame(width: 75, height: 3)
                                        }
                                    }
                                    if i == 10 {
                                        Spacer()
                                      
                                    }
                                }
                                Text("\(i)")
                                    .font(.custom("InriaSans-Regular", size: 20))
                                    .padding(.leading, -4)
                                    
                            }
                            
                        }
                    }
                }
    
            }.frame(width: 720, alignment: .center)
             .overlay(alignment: .center){
                 
                 HStack {
                     Slider(value: question.answer, in: 1 ... 10, step: 1)
                         .frame(minWidth: 720, alignment: .leading)
                         .padding(.leading, -1)
                         .tint(.clear)
                         .offset(x: -12, y: -17)
                         .overlay {
                             Rectangle()
                                 .fill(Color("ui-background"))
                                 .frame(width: 12, height: 8)
                                 .padding(.leading, 706)
                                 .offset(x: -12, y: -16)
                         }
                 }
            }
        }.frame(minWidth: 700, alignment: .center)
         .padding()
    }
    
    
    var body: some View {
        
        ZStack {
            Color.background.ignoresSafeArea()
            ScrollView {
                ScrollViewReader { proxy in
                    VStack {
                        Text("Specialist's Evaluation")
                            .bold()
                            .font(.custom("InriaSans-Regular", size: 36))
                            .padding()
                        VStack {
                            Text("Compared to other children this age, how would you rate this child for the bellow categories?")
                                .font(.custom("InriaSans-Regular", size: 30))
                                .multilineTextAlignment(.center)
                                .frame(width: 600, alignment: .center)
                        }
                        VStack {
                            ForEach($session.report.subjectiveAssesment.questions, id: \.title) { question in
                                self.slider(for: question)
                            }
                        }.padding(10)
                        Text("Please move the slider button right or left on a 10-graded scale to rate the child's overall development based on your own experience and understanding.")
                            .font(.custom("InriaSans-Regular", size: 24))
                            .lineLimit(4)
                            .minimumScaleFactor(0.5)
                            .frame(width: 700)
                            .padding()
                        
                        childMood
                        
                        additionalComments
                        
                        autoPopulation
                        HStack {
                            Button(action: {
                                showSearchResults.toggle()
                                withAnimation {
                                    proxy.scrollTo("bottom", anchor: .top)
                                }
                            }) { Text("Start Search")
                                    .font(.custom("InriaSans-Regular", size: 30))
                                    .frame(width: 500, height: 57)
                                    .foregroundColor(.white)
                                    .background(Color.init(red: 153/255, green: 153/255, blue: 153/255)).cornerRadius(10)
                                    .padding(.top, 30)
                                    .padding(.leading, 30)
                            }.id("bottom")
                            Spacer().frame(width: 40)
                            Button(action: {
                                session.section = .report
                            }) {  HStack(spacing: 5) {
                                Text("Next")
                                    .font(.custom("InriaSans-Regular", size: 25))
                                    .foregroundColor(.white)
                                    .padding(.bottom, 5)
                                
                                Image(systemName: "chevron.right")
                                    .font(.custom("InriaSans-Regular", size: 25))
                                    .foregroundColor(.white)
                            }.frame(width: 115, height: 57, alignment: .center)
                                    .background(Color.init(red: 153/255, green: 153/255, blue: 153/255)).cornerRadius(10)
                                    .padding(.top, 30)
                                
                            }
                        }
                        if showSearchResults {
                            searchResults
                        }
                        NavigationLink(destination: ScreeningReportView(session: session), tag: ScreeningSession.ScreeningSection.report, selection: $session.section) {
                                EmptyView()
                        }
                    }.frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity, alignment: .center)
                 
                        .padding(50)
                }
            }
        }
    }
}

extension ScreeningSubjectiveView {
    var childMood: some View {
        ZStack {
            VStack {
                HStack {
                    Text("Child mood")
                        .font(.custom("Montserrat Regular", size: 20))
                    
                    Spacer().frame(minWidth: 310)
                    
                    Text("Shirt color")
                        .font(.custom("Montserrat Regular", size: 20))
                        .frame(maxWidth: .infinity, alignment: .leading)
                }.padding(.leading, 20)//.background(Color.gray)
                HStack {
                    Menu {
                        Picker("Child Mood", selection: $selectedMood) {
                            ForEach(moods, id: \.self) {
                                Text("\($0)")
                            }
                        }
                        
                    } label: {
                        HStack {
                            Text(selectedMood)
                                .font(.custom("Montserrat Regular", size: 16))
                                .foregroundColor(.black)
                                .padding()
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.gray)
                                .padding(.trailing, 10)
                        }
                        .frame(width:280, height: 60)
                        .background(Color.white).cornerRadius(10)
                        .padding(.leading, 20)
                    }
                    
                    Spacer().frame(maxWidth: 130)
                    
                    Menu {
                        Picker("Select shirt color", selection: $selectShirtColor) {
                            ForEach(shirtColors, id: \.self) {
                                Text("\($0)")
                            }
                        }
                        
                    } label: {
                        HStack {
                            Text(selectShirtColor)
                                .font(.custom("Montserrat Regular", size: 16))
                                .foregroundColor(.black)
                                .padding()
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.gray)
                                .padding(.trailing, 10)
                        }
                        .frame(width:280, height: 60)
                        .background(Color.white).cornerRadius(10)
                    }
                    Spacer()
                }
            }.frame(maxWidth: 730)//.background(.red)//.padding(.leading, 20)
        }
    }
}
extension ScreeningSubjectiveView {
    var additionalComments: some View {
        ZStack {
            TextField("Additional Comments:", text: $comments)
                .font(.custom("InriaSans-Regular", size: 24))
                .padding(.leading, 20)
                .padding(.bottom, 150)
                .frame(width: 695, height: 200)
                .background(Color("ui-commentBackground"))
                .cornerRadius(10)
        }.padding()
    }
}

extension ScreeningSubjectiveView {
    var autoPopulation: some View {
        VStack(spacing: 30) {
                Text("Auto-Population of Report Verbiage (Optional)")
                    .font(.custom("InriaSans-Regular", size: 33)).fontWeight(.semibold)
                    .frame(maxWidth: 685, alignment: .leading)
                    .padding(.leading, 10)
                    .padding(.bottom, 10)
                    
      
                Text("Find the closest matching previous report by: ")
                    .font(.custom("InriaSans-Regular", size: 26))
                    .frame(maxWidth: 685, alignment: .leading)
                    .padding(.leading, 10)
          
            HStack {
                AutoPopulationCheckBoxView(isChecked: $worst3CategoriesIsChecked)
                    .padding(.leading, 30)
                Text("Worst 3 categories")
                    .font(.custom("InriaSans-Regular", size: 24))
                    .frame(minWidth: 200, alignment: .leading)
                    .onTapGesture {
                        withAnimation(.linear(duration: 0.4)){
                           worst3CategoriesIsChecked.toggle()
                        }
                    }
                Spacer().frame(maxWidth: 70)
                
                AutoPopulationCheckBoxView(isChecked: $worst3CategoriesOrderIsChecked)
                Text("Worst 3 categories order")
                    .font(.custom("InriaSans-Regular", size: 24))
                    .onTapGesture {
                        withAnimation(.linear(duration: 0.4)){
                           worst3CategoriesOrderIsChecked.toggle()
                        }
                    }
            }
             .frame(maxWidth: 685, alignment: .leading)
           
            
            HStack {
                AutoPopulationCheckBoxView(isChecked: $worstCategoriesIsChecked)
                    .padding(.leading, 30)
                Text("Worst categories")
                    .font(.custom("InriaSans-Regular", size: 24))
                    .frame(minWidth: 200, alignment: .leading)
                    .onTapGesture {
                        withAnimation(.linear(duration: 0.4)){
                           worstCategoriesIsChecked.toggle()
                        }
                    }
                
                Spacer().frame(maxWidth: 70, minHeight: 10)
                
                AutoPopulationCheckBoxView(isChecked: $ageRangeIsChecked)
                Text("Age range:")
                    .font(.custom("InriaSans-Regular", size: 24))
                    .onTapGesture {
                        withAnimation(.linear(duration: 0.4)){
                           ageRangeIsChecked.toggle()
                        }
                    }
                Text("From")
                    .font(.custom("InriaSans-Regular", size: 20))
                    .padding(.leading, 10)
                Menu {
                    Picker("Age range", selection: $selectedAge1) {
                        ForEach(ageRange1, id: \.self) {
                            Text("\($0)")
                        }
                    }
                    
                } label: {
                    Text("\(selectedAge1)")
                        .font(.custom("Montserrat Regular", size: 16))
                        .foregroundColor(.black)
                        .frame(width: 30, height: 30)
                        .background(.white).cornerRadius(6)
                }
                Text("To")
                    .font(.custom("InriaSans-Regular", size: 20))
                Menu {
                    Picker("Age range", selection: $selectedAge2) {
                        ForEach(ageRange2, id: \.self) {
                            Text($0)
                        }
                    }
                    
                } label: {
                    HStack {
                            Text("\(selectedAge2)")
                                .font(.custom("Montserrat Regular", size: 16))
                                .foregroundColor(.black)
                                .frame(width: 30, height: 30)
                                .background(.white).cornerRadius(6)
                    }
                     
                }
            }.frame(maxWidth: 685, alignment: .leading)
            HStack {
                AutoPopulationCheckBoxView(isChecked: $locationIsChecked)
                    .padding(.leading, 30)
                Text("Location")
                    .font(.custom("InriaSans-Regular", size: 24))
                    .frame(minWidth: 200, alignment: .leading)
                    .onTapGesture {
                        withAnimation(.linear(duration: 0.4)){
                            locationIsChecked.toggle()
                        }
                    }
                
                Spacer().frame(maxWidth: 70, minHeight: 10)
                
                AutoPopulationCheckBoxView(isChecked: $previousReportIsChecked)
                Text("Previous Report")
                    .font(.custom("InriaSans-Regular", size: 24))
                    .onTapGesture {
                        withAnimation(.linear(duration: 0.4)){
                          previousReportIsChecked.toggle()
                        }
                    }
            }.frame(maxWidth: 685, alignment: .leading)
                .padding(.bottom, -40)
            
            HStack {
                AutoPopulationCheckBoxView(isChecked: $screeningNameIsChecked)
                    .padding(.leading, 30)
                Text("Screening Name")
                    .font(.custom("InriaSans-Regular", size: 24))
                    .frame(minWidth: 200, alignment: .leading)
                    .onTapGesture {
                        withAnimation(.linear(duration: 0.4)){
                            screeningNameIsChecked.toggle()
                        }
                    }
                
                Spacer().frame(maxWidth: 70, minHeight: 10)
                
                AutoPopulationCheckBoxView(isChecked: $totalScoreIsChecked)
                Text("Total Score:")
                    .font(.custom("InriaSans-Regular", size: 24))
                    .frame(minWidth: 100)
                    .onTapGesture {
                        withAnimation(.linear(duration: 0.4)){
                            totalScoreIsChecked.toggle()
                        }
                    }
                HStack {
                    Text("From")
                        .font(.custom("InriaSans-Regular", size: 20))
                       
                    Picker("Total Score", selection: $selectedTotalScore1) {
                        ForEach(totalScore1, id: \.self) {
                            Text("\($0)")
                        }
                    }.frame(height: 110)
                     .pickerStyle(WheelPickerStyle()).frame(width: 53)
                  
                     .labelsHidden()
                    
                    Text("To")
                        .font(.custom("InriaSans-Regular", size: 20))
                       
                    Picker("Age range", selection: $selectedTotalScore2) {
                        ForEach(totalScore2, id: \.self) {
                            Text("\($0)")
                            }
                        }
                        .frame(height: 110)
                        .pickerStyle(WheelPickerStyle()).frame(width: 53)
                        .labelsHidden()
                }//.padding(.leading, 5)
                    
                }
                .frame(maxWidth: 685, alignment: .leading)
        
                HStack {
                    AutoPopulationCheckBoxView(isChecked: $assessmentNameIsChecked)
                        .padding(.leading, 30)
                    Text("Assessment Name")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .frame(minWidth: 200, alignment: .leading)
                        .onTapGesture {
                            withAnimation(.linear(duration: 0.4)){
                                assessmentNameIsChecked.toggle()
                            }
                        }
                    
                    Spacer().frame(maxWidth: 70, minHeight: 10)
                    
                    AutoPopulationCheckBoxView(isChecked: $interventionIsChecked)
                    Text("Intervention/Training \nLesson Name")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .frame(height: 60)
                        .onTapGesture {
                            withAnimation(.linear(duration: 0.4)){
                                interventionIsChecked.toggle()
                            }
                        }
                }.frame(maxWidth: 685, minHeight: 40,  alignment: .leading)
                .padding(.top, -40)
        }
    }
}

extension ScreeningSubjectiveView {
    var searchResults: some View {
        ZStack{
            VStack {
                HStack {
                    Text("Number of Matching Reports: ")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding(.top, 20)
                    Text("\(matchingResults)")
                        .font(.custom("InriaSans-Bold", size: 24))
                        .padding(.top, 20)
                }.padding()
                Text("Choose one of the below most matching reports: ")
                    .font(.custom("InriaSans-Regular", size: 24))
                VStack(alignment: .leading) {
                    Text("1. Joe Doe : 5 yrs, 45% score, A Location, Semantics Worst Category, SLPS2 Screening")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding()
                    Text("1. Joe Doe : 6 yrs, 45% score,  B Location, Idioms Worst Category, NLL-A Assessment")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding()
                    Text("1. Joe Doe : 5 yrs, 45% score, A Location, Semantics Worst Category, SLPS2 Screening")
                        .font(.custom("InriaSans-Regular", size: 24))
                        .padding()
                }
            }.frame(width: 765, height: 460, alignment: .top)
             .background(Color("ui-commentBackground")).cornerRadius(10)
            Spacer()
        }.padding(.vertical, 30)
    }
}

struct ScreeningSubjectiveView_Previews: PreviewProvider {
    static var previews: some View {
        let sesion = ScreeningSession()
        sesion.loadData(bundleName: "modular")
        return ScreeningSubjectiveView(session: sesion)
    }
}
