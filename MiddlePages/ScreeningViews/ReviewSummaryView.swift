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
            Color("ui-background").ignoresSafeArea()
            VStack {
                HStack {
                    Spacer()
                    Button(action:  {
                        presentationMode.wrappedValue.dismiss()
                    }, label: {
                        Image(systemName: "multiply")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20)
                            .foregroundColor(.primary)
                    }).padding(.trailing, 75)
                }
                HStack {
                    if session.report.riskSummaryIsOptedOut {
                        Text("Risk Summary")
                            .font(.custom("InriaSans-bold", size: 26))
                            .foregroundColor(.gray)
                    } else {
                        Text("Risk Summary")
                            .font(.custom("InriaSans-bold", size: 26))
                    }
                    ZStack {
                        Circle()
                            .fill(Color.black)
                            .frame(maxWidth: 25)
                            .padding(.top, 5)
                        Text("i")
                            .bold()
                            .font(.custom("InriaSans-Regular", size: 20))
                            .foregroundColor(.white)
                            .padding(.top, 5)
                        
                    }.padding(.leading, 5)
                    
                    Spacer().frame(maxWidth: 355)
                    OptOutButtonViewModel(isChecked: $session.report.riskSummaryIsOptedOut)
                    
                }.padding(.top, 100)
                
                ZStack(alignment: .topLeading) {
                    if session.report.riskSummaryText.isEmpty {
                            Text("Type here...")
                                .foregroundColor(.gray)
                                .padding(EdgeInsets(top: 8, leading: 4, bottom: 0, trailing: 0))
                        }
                    TextEditor(text: $session.report.riskSummaryText)
                        .disabled(session.report.riskSummaryTextIsSaved)
                    }
                    .scrollContentBackground(.hidden)
                    .frame(width: 695, height: 200)
                    .background(Color("ui-commentBackground"))
                    .cornerRadius(5)
                    .foregroundColor(.primary)
                    .onTapGesture {
                        session.report.riskSummaryTextIsSaved.toggle()
                    }
                    
                    Button(action: {
                        session.report.riskSummaryTextIsSaved = true
                    }) {
                        Text("Save")
                            .font(.custom("InriaSans-Regular", size: 36))
                            .foregroundColor(.white)
                            .frame(width: 695, height: 50)
                            .background(Color(red: 153/255, green: 153/255, blue: 153/255))
                            .cornerRadius(10)
                    }
                    .padding(.top, 10)
                    .disabled(session.report.riskSummaryIsOptedOut)
        
                previousTests
                
                Spacer()
            }
        }
    }
}

extension ReviewSummaryView {
    var previousTests: some View {
        VStack {
            Text("Previous Tests")
                .font(.custom("InriaSans-Regular", size: 26))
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

struct ReviewSummaryView_Previews: PreviewProvider {
    static var previews: some View {
        let session = SessionModel();
        session.loadData(bundleName: "modular")
      return ReviewSummaryView(session: session)
    }
}
