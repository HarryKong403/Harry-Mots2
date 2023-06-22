//
//  ScreeningSubjectiveView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji  05/23/23.
//

import SwiftUI


struct ScreeningSubjectiveView: View {
    @StateObject var session: ScreeningSession
    
    @State private var matchingResults = 13
    @State private var showSearchResults = false
        
    @State private var comments = ""
    @State private var ageRange = ""
    

    @State private var naToggle = false

    var body: some View {
        ZStack {
            Color.background.ignoresSafeArea()
            ScrollView {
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
                            ForEach($session.report.subjectiveAssessment.questions, id: \.title) { question in
                                self.slider(for: question)
                            }
                        }.padding(10)
                        Text("Please move the slider button right or left on a 10-graded scale to rate the child's overall development based on your own experience and understanding.")
                            .font(.custom("InriaSans-Regular", size: 24))
                            .lineLimit(4)
                            .minimumScaleFactor(0.5)
                            .frame(width: 700)
                            .padding()
                        
                        ChildMoodAndShirtColorView()
                
                        additionalComments
                        
                        AutoPopulationView()
          
                        searchAndNextButton
                        
                        if showSearchResults {
                            searchResults
                        }
                    }.frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity, alignment: .center)
                 
                        .padding(50)
                }
        }
    }
    func slider(for question: Binding<ScreeningSubjectiveQuestion>) -> some View {
        VStack {
            HStack {
                if question.notApplicable.wrappedValue {
                    // Display the question title with gray color if it is marked as not applicable
                    Text("\(question.wrappedValue.title)")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.custom("InriaSans-Regular", size: 26))
                        .foregroundColor(.gray)
                } else {
                    Text("\(question.wrappedValue.title)")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.custom("InriaSans-Regular", size: 26))
                }
                    Spacer()
                
                Toggle("", isOn: question.notApplicable)
                  .frame(width: 90)
                 .tint(Color(.gray))
                Text("N/A")
                    .font(.custom("InriaSans-Regular", size: 22))
                    .padding(.trailing, 30)
            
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
                 ZStack {
                     HStack{
                         Slider(value: question.answer, in: 1 ... 10, step: 1)
                             .frame(minWidth: 720, alignment: .leading)
                             .padding(.leading, -1)
                             .tint(.clear)
                             .offset(x: -12, y: -17)
                             .disabled(question.notApplicable.wrappedValue)
                             .overlay {
                                 if question.answer.wrappedValue == 10 {
                                     Rectangle()
                                         .frame(width: 12, height: 10).cornerRadius(5)
                                         .foregroundColor(.clear)
                                         .padding(.leading, 706)
                                         .offset(x: -12, y: -16)
                                         .layoutPriority(/*@START_MENU_TOKEN@*/-4/*@END_MENU_TOKEN@*/)
                                 } else {
                                     Rectangle()
                                         .frame(width: 12, height: 10).cornerRadius(5)
                                         .foregroundColor(Color.background).opacity(1)
                                         .padding(.leading, 706)
                                         .offset(x: -12, y: -16)
                                         .layoutPriority(/*@START_MENU_TOKEN@*/-4/*@END_MENU_TOKEN@*/)
                                 }
                             }
                     }
                 }
            }
        }.frame(minWidth: 700, alignment: .center)
         .padding()
    }
}
extension ScreeningSubjectiveView {

    var searchAndNextButton: some View {
        ScrollViewReader { proxy in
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
                NavigationLink(destination: ScreeningConfigureReportView(session: session)) {
                    HStack(spacing: 5) {
                        Text("Next")
                            .font(.custom("InriaSans-Regular", size: 25))
                            .foregroundColor(.white)
                            .padding(.bottom, 5)
                        
                        Image(systemName: "chevron.right")
                            .font(.custom("InriaSans-Regular", size: 25))
                            .foregroundColor(.white)
                    }
                    .frame(width: 115, height: 57, alignment: .center)
                    .background(Color(red: 153/255, green: 153/255, blue: 153/255))
                    .cornerRadius(10)
                    .padding(.top, 30)
                }
             }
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
