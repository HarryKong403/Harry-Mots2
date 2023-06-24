//
//  ScreeningReviewSummary.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 6/23/23.
//

import SwiftUI

struct ScreeningReviewSummaryView: View {
    @State private var riskSummaryIsOptedOut = false
    @State private var riskSummaryText = ""
    
    var previousTestsHeader: some View {
        HStack(spacing: 195) {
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
                    if riskSummaryIsOptedOut {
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
                            .frame(maxWidth: 30)
                            .padding(.top, 5)
                        Text("i")
                            .bold()
                            .font(.custom("InriaSans-Regular", size: 20))
                            .foregroundColor(.white)
                            .padding(.top, 5)
                        
                    }.padding(.leading, 5)
                    
                    Spacer().frame(maxWidth: 355)
                    ScreeningCheckBoxView(isChecked: $riskSummaryIsOptedOut)
                    
                    Text("Opt-out")
                        .font(.custom("InriaSans-Regular", size: 26))
                    
                }.padding(.top, 50)
                
                ZStack(alignment: .topLeading) {
                    if riskSummaryText.isEmpty {
                        Text("Type here...")
                            .foregroundColor(.gray)
                            .padding(EdgeInsets(top: 8, leading: 4, bottom: 0, trailing: 0))
                    }
                    TextEditor(text: $riskSummaryText)
                        .foregroundColor(.primary)
                }
                .scrollContentBackground(.hidden)
                .frame(width: 695, height: 200)
                .background(Color("ui-commentBackground"))
                .cornerRadius(5)
                .foregroundColor(.blue)
                .disabled(riskSummaryIsOptedOut)
        
         
                previousTests
                
                Spacer()
            }
        }
    }
}

extension ScreeningReviewSummaryView {
    var previousTests: some View {
        VStack {
            Text("Previous Tests")
                .font(.custom("InriaSans-Regular", size: 26))
                .padding()
            List {
                Section {
                    self.previousTestsHeader
                }
                Section {
                    
                }
            }.scrollContentBackground(.hidden)
             .padding(.top, -30)
             .frame(maxWidth: 600)
        }
    }
}

struct ScreeningReviewSummaryView_Previews: PreviewProvider {
    static var previews: some View {
        ScreeningReviewSummaryView()
    }
}
