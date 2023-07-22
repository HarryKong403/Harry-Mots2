//
//  ScreeningReviewSummary.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 6/23/23.
//

import SwiftUI

struct ReviewSummaryView: View {
    @Environment(\.presentationMode) var presentationMode
    @StateObject var session: SessionModel
    
    @State private var riskSummaryIsOptedOut = false
    @State private var riskSummaryTextIsSaved = false
    @State private var riskSummaryText = ""
    
    
    // this is for attention emotion box
    
    @Environment(\.presentationMode) var presentMode
    
    @State private var attentionSocialEmotionalFunctioningText = ""
    @State private var attentionSocialEmotionalFunctioningTextIsSaved = false
    @State private var attentionIsOptedOut = false
    
    
    
    let tests = ["NLL-A", "NLM-A", "NLC-A"]
    
    var previousTestsHeader: some View {
        HStack(spacing: 200) {
            Text("Name")
                .font(.custom("InriaSans-Regular", size: 20))
            Text("Score")
                .font(.custom("InriaSans-Regular", size: 20))
            Text("Date")
                .font(.custom("InriaSans-Regular", size: 20))
            
        }.listRowBackground(Color("ui-commentBackground"))
    }
    
    
    var body: some View {
            ZStack {
                
                Color.gradientBackground.ignoresSafeArea()
                ScrollView{
                
                VStack{
                    Text("Qualatative Summaries")
                        .font(.inriaBold)
                        .padding(.top, 60)
                    Text("Complete the optional summaries below or select opt-out")
                        .font(.inriaBoldSubtitle)
                        .foregroundColor(Color.gray)
                        .multilineTextAlignment(.center)
                        .frame(width: 600)
                        .padding(.bottom, -50)
                   
                    riskSummary
//                     Spacer()
                    AttentionEmotionSummary
                    previousTests
                    nextButton
                    
                }
                
                
            }
        }
    }
}

extension ReviewSummaryView{
    var AttentionEmotionSummary: some View{
        VStack(alignment: .leading) {
            
            HStack {
                if attentionIsOptedOut {
                    Text("Attention, Emotional and Social Functioning")
                        .font(.custom("InriaSans-bold", size: 26))
                        .foregroundColor(.gray)
                } else {
                    Text("Attention, Emotional and Social Functioning")
                        .font(.custom("InriaSans-bold", size: 26))
                }

                Image(systemName: "info.circle.fill")
                    .font(.system(size: 23, weight: .heavy))

                Spacer().frame(maxWidth: 28)
                OptOutButtonViewModel(isChecked: $session.report.riskSummaryIsOptedOut)
                                }.padding(.top, 100)

            ZStack(alignment: .topLeading) {
                if attentionSocialEmotionalFunctioningText.isEmpty {
                    Text("Type here...")
                        .foregroundColor(.gray)
                        .padding(EdgeInsets(top: 8, leading: 4, bottom: 0, trailing: 0))
                }
                TextEditor(text: $attentionSocialEmotionalFunctioningText)
                    .foregroundColor(.primary)
                    .disabled(attentionSocialEmotionalFunctioningTextIsSaved)
            }
            .scrollContentBackground(.hidden)
            .frame(width: 695, height: 200)
            .background(Color("ui-commentBackground"))
            .cornerRadius(5)
            .foregroundColor(.blue)
            .disabled(attentionIsOptedOut)
            .onTapGesture {
                attentionSocialEmotionalFunctioningTextIsSaved.toggle()
            }


            Button(action: {
                attentionSocialEmotionalFunctioningTextIsSaved.toggle()
            }) {
                Text("Save")
                    .font(.custom("InriaSans-Regular", size: 36))
                    .foregroundColor(.white)
                    .frame(width: 695, height: 50)
                    .background(Color(red: 153/255, green: 153/255, blue: 153/255))
                    .cornerRadius(10)
            }
            .padding(.top, 10)
            .padding(.bottom)
            .disabled(attentionIsOptedOut)
        }
    }
}


extension ReviewSummaryView{
    var riskSummary: some View{
        VStack {
            HStack {
                if riskSummaryIsOptedOut {
                    Text("Risk Summary")
                        .font(.custom("InriaSans-bold", size: 26))
                        .foregroundColor(.gray)
                } else {
                    Text("Risk Summary")
                        .font(.custom("InriaSans-bold", size: 26))
                }
                Image(systemName: "info.circle.fill")
                    .font(.system(size: 23, weight: .heavy))
                
                Spacer().frame(maxWidth: 355)
                OptOutButtonViewModel(isChecked: $session.report.riskSummaryIsOptedOut)
                                }.padding(.top, 100)
            
            ZStack(alignment: .topLeading) {
                if riskSummaryText.isEmpty {
                    Text("Type here...")
                        .foregroundColor(.gray)
                        .padding(EdgeInsets(top: 8, leading: 4, bottom: 0, trailing: 0))
                }
                TextEditor(text: $riskSummaryText)
                    .disabled(riskSummaryTextIsSaved)
            }
            .scrollContentBackground(.hidden)
            .frame(width: 695, height: 200)
            .background(Color("ui-commentBackground"))
            .cornerRadius(5)
            .foregroundColor(.primary)
            .onTapGesture {
                riskSummaryTextIsSaved.toggle()
            }
            
            Button(action: {
                riskSummaryTextIsSaved = true
            }) {
                Text("Save")
                    .font(.custom("InriaSans-Regular", size: 36))
                    .foregroundColor(.white)
                    .frame(width: 695, height: 50)
                    .background(Color(red: 153/255, green: 153/255, blue: 153/255))
                    .cornerRadius(10)
            }
            .padding(.top, 10)
            .disabled(riskSummaryIsOptedOut)
            
        }
    }
}
extension ReviewSummaryView {
    var previousTests: some View {
        VStack {
            Text("Previous Tests")
                .font(.custom("InriaSans-Regular", size: 26))
                .bold()
                .padding(.top, 30)
            
            List {
                Section {
                    session.previousTestsHeader
                    HStack(spacing: 210) {
                        Text("NLL-A")
                        Text("75")
                            .padding(.leading, 2)
                        Text( "06/28/2022")
                    }
                    HStack(spacing: 210) {
                        Text("NLL-A")
                        Text("50")
                            .padding(.leading, 2)
                        Text( "01/20/2023")
                    }
                    HStack(spacing: 210) {
                        Text("NLR-A")
                        Text("89")
                            .padding(.leading, 2)
                        Text( "02/02/2023")
                    }
                }
                }.scrollContentBackground(.hidden)
                 .padding(.top, -40)
                 .frame(maxWidth: 650)
        }
    }
}

extension ReviewSummaryView{
    var nextButton: some View{
        Button(action: {
            
        }) {
            NavigationLink(destination: ReportMenuView(session: session)) {
                HStack{
                           Spacer()
                           Text("Next")
                               .font(.inria)
                               .foregroundColor(.white)
                               .bold()
                               .padding()
                               .background(Color("AccentColor").opacity(0.8))
                               .cornerRadius(20)
                               .padding(.trailing, 60)
                       }
                
            }
        }
    }
}

struct ReviewSummaryView_Previews: PreviewProvider {
    static var previews: some View {
        let session = SessionModel();
        session.loadData(bundleName: "modular")
      return ReviewSummaryView(session: session)
    }
}
