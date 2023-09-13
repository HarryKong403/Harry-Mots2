//
//  ScreeningReviewSummary.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 6/23/23.
//

import SwiftUI
import RichTextKit
import PhotosUI

struct ReviewSummaryView: View {
    @Environment(\.presentationMode) var presentationMode
    @StateObject var session: SessionModel
    
    @State private var attentionIsOptedOut = false
    @State private var attentionSocialEmotionalFunctioningTextIsSaved = false
    
    @State private var riskSummaryIsOptedOut = false
    @State private var riskSummaryTextIsSaved = false
    
    @State private var summaryOfConclusionsIsOptedOut = false
    @State private var summaryOfConclusionsTextIsSaved = false
    
    @State private var furtherTasksAndRecommendationsIsOptedOut = false
    @State private var furtherTasksAndRecommendationsTextIsSaved = false
    
    @State private var technologyDetailsIsOptedOut = false
    @State private var technologyDetailsTextIsSaved = false
    
    @State var ConfigureOrderHasAppeared = false
    
    // this is for attention emotion box
    
    @Environment(\.presentationMode) var presentMode
        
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
                   
                    attentionEmotionSummary
                        .padding(.bottom, 50)
                    
                    riskSummary
                        .padding(.bottom, 50)
                    
                    summaryOfConclusions
                        .padding(.bottom, 50)

                    futherTasksAndRecommendations
                        .padding(.bottom, 50)

                    technologyDetails
                        .padding(.bottom, 50)
                    
                    previousTests
                        .frame(height: 300)
                    nextButton
                    
                }
            }
        }
    }
}


extension ReviewSummaryView{
    var attentionEmotionSummary: some View{
        VStack() {
            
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

                Spacer()
                
                OptOutButtonViewModel(isChecked: $session.report.attentionSocialEmotionalFunctioningIsOptedOut)
            }
            .padding(.horizontal)

            // Create a RichTextEditor entity here
            VStack {
                ImagePickerView()
                    .disabled(attentionIsOptedOut)
                
                // Rich text window editor
                EditorScreen(session: session, element: "attentionEmotionSocial", text: session.attentionSocialEmotionalFunctioningText)
                
                
            }
            .navigationViewStyle(.stack)
            .disabled(riskSummaryIsOptedOut)
            .padding(.horizontal)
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
                
                Spacer()

                OptOutButtonViewModel(isChecked: $session.report.riskSummaryIsOptedOut)
            }.padding(.horizontal)
            
            // Create a RichTextEditor entity here
            VStack {
                ImagePickerView()
                    .disabled(riskSummaryIsOptedOut)
                
                // Rich text window editor
                EditorScreen(session: session, element: "riskSummary", text: session.riskSummaryText)
            }
            .navigationViewStyle(.stack)
            .disabled(session.report.riskSummaryIsOptedOut)
            .padding(.horizontal)
        }
    }
}


extension ReviewSummaryView{
    var summaryOfConclusions: some View{
        VStack {
            HStack {
                if summaryOfConclusionsIsOptedOut {
                    Text("Summary of Conclusions")
                        .font(.custom("InriaSans-bold", size: 26))
                        .foregroundColor(.gray)
                } else {
                    Text("Summary of Conclusions")
                        .font(.custom("InriaSans-bold", size: 26))
                }
                Image(systemName: "info.circle.fill")
                    .font(.system(size: 23, weight: .heavy))
                
                Spacer()

                OptOutButtonViewModel(isChecked: $session.report.summaryOfConclusionsIsOptedOut)
            }.padding(.horizontal)
            
            // Create a RichTextEditor entity here
            VStack {
                ImagePickerView()
                    .disabled(summaryOfConclusionsIsOptedOut)
                
                // Rich text window editor
                EditorScreen(session: session, element: "summaryOfConclusions", text: session.summaryOfConclusionsText)
            }
            .navigationViewStyle(.stack)
            .disabled(session.report.summaryOfConclusionsIsOptedOut)
            .padding(.horizontal)
        }
    }
}


extension ReviewSummaryView{
    var futherTasksAndRecommendations: some View{
        VStack {
            HStack {
                if furtherTasksAndRecommendationsIsOptedOut {
                    Text("Further Tasks and Recommendations")
                        .font(.custom("InriaSans-bold", size: 26))
                        .foregroundColor(.gray)
                } else {
                    Text("Further Tasks and Recommendations")
                        .font(.custom("InriaSans-bold", size: 26))
                }
                Image(systemName: "info.circle.fill")
                    .font(.system(size: 23, weight: .heavy))
                
                Spacer()

                OptOutButtonViewModel(isChecked: $session.report.furtherTasksAndRecommendationsIsOptedOut)
            }.padding(.horizontal)
            
            // Create a RichTextEditor entity here
            VStack {
                ImagePickerView()
                    .disabled(furtherTasksAndRecommendationsIsOptedOut)
                
                // Rich text window editor
                EditorScreen(session: session, element: "furtherTasksAndRecommendations", text: session.furtherTasksAndRecommendationsText)
            }
            .navigationViewStyle(.stack)
            .disabled(session.report.furtherTasksAndRecommendationsIsOptedOut)
            .padding(.horizontal)
        }
    }
}


extension ReviewSummaryView{
    var technologyDetails: some View{
        VStack {
            HStack {
                if technologyDetailsIsOptedOut {
                    Text("Technology Details")
                        .font(.custom("InriaSans-bold", size: 26))
                        .foregroundColor(.gray)
                } else {
                    Text("Technology Details")
                        .font(.custom("InriaSans-bold", size: 26))
                }
                Image(systemName: "info.circle.fill")
                    .font(.system(size: 23, weight: .heavy))
                
                Spacer()

                OptOutButtonViewModel(isChecked: $session.report.technologyDetailsIsOptedOut)
            }.padding(.horizontal)
            
            // Create a RichTextEditor entity here
            VStack {
                ImagePickerView()
                    .disabled(technologyDetailsIsOptedOut)
                
                // Rich text window editor
                EditorScreen(session: session, element: "technologyDetails", text: session.technologyDetailsText)
            }
            .navigationViewStyle(.stack)
            .disabled(session.report.technologyDetailsIsOptedOut)
            .padding(.horizontal)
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
