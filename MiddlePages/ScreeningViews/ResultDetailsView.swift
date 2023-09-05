//
//  ResultDetails.swift
//  MiddlePages
//
//  Created by yasmin aref on 8/31/23.
//

import SwiftUI

//import Charts
//import SwiftUICharts
//import WebKit


struct ResultDetailsView: View {
    
    @StateObject var session: SessionModel
    @State var scoreValue: Float = 0.0
    
    let resultCharts = ["Total Score", "Areas of Strength", "Unanswered Questions"]
    
    var resultChartStates: [String: Binding<Bool>]{
        [
            "Total Score": $session.totalScoreIsChecked,
            "Unanswered Questions":$session.unansweredQuestionsIsChecked,
            "Areas of Strength":  $session.strengthIsChecked
        ]
    }

    
    var body: some View {
        ZStack{
            Color.gradientBackground.ignoresSafeArea()
            ScrollView(showsIndicators: false){
                VStack(spacing: 40){
                    HStack{
                        Spacer()
                        patientProfile
                            .padding(.trailing)
                    }
                    
                    Text("Result Details")
                        .bold()
                        .font(.custom("InriaSans-Regular", size: 48))
                        .padding(.top, 50)
                    Text("Click More or Visit 'Test Scores' to See Specific Score Details")
                            .font(.inriaBoldSubtitle)
                            .multilineTextAlignment(.center)
                            .foregroundColor(Color.gray)
                    score

                    HStack{
                        unansweredQuestions
                            .padding()
                        strength
                    }
                    nextButton
                }
            }
            
        }
    }
}

// BASIC INFO BUTTON
extension ResultDetailsView{
    var patientProfile: some View{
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


// code for circle animation and score % display, called in var score

struct animationScore: View{
    @Binding var score: Float
    var body: some View{
        ZStack{
            Circle()
                .stroke(lineWidth: 20.0)
                .opacity(0.20)
                .foregroundColor(Color.white)
            VStack{
                Text("\(Int(score * 100))%") // convert float to int
                    .font(.custom("InriaSans-Regular", size: 45))
            }

            Circle()
                .trim(from: 0.0, to: CGFloat(min(self.score, 1.0)))
                .stroke(style: StrokeStyle(lineWidth: 12.0, lineCap: .round, lineJoin: .round))
                .foregroundColor(Color.forestGreen)
                .rotationEffect(Angle(degrees: 270))
                .animation(.easeInOut(duration: 2.0), value: score)

                  }

            }
        }

 
extension ResultDetailsView{
    var score: some View{
        VStack{
            HStack{
                Text("TOTAL SCORE")
                    .font(.custom("InriaSans-Regular", size: 35))
                    .bold()
                    .padding()
                    
    
                NavigationLink(destination: TestScoresView(session: session)) {
                    // lets them see the individual questions they got right or wrong
                    Text("More")
                        .font(.inriaSmall)
                        .foregroundColor(.gray)
                        .padding(7)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(11)
                }
               
            }
           HStack{
                animationScore(score: self.$scoreValue)
                    .frame(width: 160.0, height: 160.0)
                    .padding(20).onAppear(){
                        self.scoreValue = 0.79
                    }
               
               VStack{
                   HStack{
                       Rectangle()
                           .cornerRadius(5)
                           .opacity(0.50)
                           .foregroundColor(Color.forestGreen)
                           .frame(width: 25, height: 25)
                       Text("Correct:")
                           .padding()
                           .font(.inria)
                           //.padding(.trailing, 10)
                       Text("\(Int(scoreValue * 100))/100")
                       // convert float to int for display
                           .font(.inria)
                   }
                   .padding(.bottom, -30)
                   HStack{
                       Rectangle()
                           .cornerRadius(5)
                           .opacity(0.20)
                           .foregroundColor(Color.white)
                           .frame(width: 25, height: 25)
                       Text("Incorrect:")
                           .padding()
                           .font(.inria)
                       Text("\(100 - Int(scoreValue * 100))/100")
                       // convert float to int for display
                           .font(.inria)
                   }
                   .padding(.horizontal)
               }

            }

            if scoreValue >= 0.8 {
                            Text("Pass") // Display "Pass" when score is 80% or higher
                                .font(.inriaBoldSubtitle)
                        } else {
                            Text("Fail") // Display "Fail" when score is less than 80%
                                .font(.inriaBold)
                        }

        }
        .padding()
        .background(Color("ui-commentBackground"))
        .cornerRadius(30)
    }
}

extension ResultDetailsView{
    var unansweredQuestions: some View {
        HStack{
            VStack {
                Text("Unanswered Questions")
                    .font(.custom("InriaSans-Regular", size: 24))
                    .bold()
                    .foregroundColor(.white)
                    .padding()

                Text("14/100")
                    .font(.custom("InriaSans-Regular", size: 35))
                    .foregroundColor(.white)
                    .bold()
                    .padding(25)
                    .background(Color.accentColor)
                    .cornerRadius(30)

                Text("Top Category Skipped")
                    .font(.custom("InriaSans-Regular", size: 24))
                    .bold()
                    .foregroundColor(.white)
                    .padding()


                Text("Locomotion")
                    .font(.custom("InriaSans-Regular", size: 35))
                    .foregroundColor(.gray)
                    .bold()
                    .padding(25)
                    .background(Color("ui-commentBackground"))
                    .cornerRadius(30)
            }

        }
        .padding()
        .background(Color.black.opacity(0.3))
        .cornerRadius(30)
    }
}
extension ResultDetailsView{
    var strength: some View{
        Group{
                    VStack {
                        VStack{
                            Text("Strongest Category:")
                                .font(.custom("InriaSans-Regular", size: 24))
                                .bold()
                                .foregroundColor(.black)
                                .padding()
        
                            Text("Grasping")
                                .font(.custom("InriaSans-Regular", size: 35))
                                .foregroundColor(.white)
                                .bold()
                                .padding(25)
                                .background(Color.forestGreen.opacity(0.75))
                                .cornerRadius(30)
                        }
        
                        Text("Answered Correctly:")
                            .font(.custom("InriaSans-Regular", size: 24))
                            .foregroundColor(.black)
                            .bold()
                            .padding()
        
                        Rectangle()
                            .fill(Color.black.opacity(0.1))
                            .frame(width: 190, height: 90).cornerRadius(30)
                            .overlay(
                                Text("8/12")
                                    .font(.custom("InriaSans-Regular", size: 35))
                                    .foregroundColor(.gray)
                                    .bold()
                                    .padding()
                            )
                    }
                    .padding()
                    .padding(.bottom)
                    .background(Color.white.opacity(0.3))
                    .cornerRadius(30)
        
                }
            }
    }

extension ResultDetailsView{
        var nextButton: some View {
            HStack {
                Spacer().frame(maxWidth: 600)
                NavigationLink(destination: ReportMenuView(session: session)) {
                    // Next button to navigate to the ScreeningReportView
                    HStack(spacing: 5) {
                        Text("Next")
                            .font(.custom("InriaSans-Regular", size: 25))
                            .foregroundColor(.white)
                            .padding(.bottom, 5)
    
                        Image(systemName: "chevron.right")
                            .font(.custom("InriaSans-Regular", size: 25))
                            .foregroundColor(.white)
                    }.frame(width: 115, height: 53, alignment: .center)
                        .background(Color.init(red: 153/255, green: 153/255, blue: 153/255)).cornerRadius(10)
                        .padding(.top, 20)
                }
            }
        }
}
    
struct ResultDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        let sesion = SessionModel()
            sesion.loadData(bundleName: "modular")
        //        return ConfigureReportView(session: sesion)
        return ResultDetailsView(session: sesion)
    }
}



