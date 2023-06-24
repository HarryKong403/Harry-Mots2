//
//  ScreeningTestScores.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 6/13/23.
//

import SwiftUI

struct TestScoreView: View {
    @StateObject var session: ScreeningSession
    var body: some View {
        ScreeningReportView(session: session)
    }
}

struct SideBar: View {
    @StateObject var session: ScreeningSession
    var body: some View {
        VStack(spacing: 30) {
            Image("CompanyLogo")
                .resizable()
                .scaledToFit()
                .frame(width: 150)
                .padding(.top, -60)
            List(ConfigureReportSideBarModel.allCases, id: \.rawValue) { option in
                if option == .TestScore {
                    NavigationLink(destination: ScreeningReportView(session: session)) {
                        Text(option.title)
                            .padding(.leading, 30)
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(.all, 5)
                    }
                } else if option == .AttentionEmotion {
                    NavigationLink(destination: AttentionEmotionView()) {
                        Text(option.title)
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(.leading, 30)
                            .padding(.all, 5)
                    }
                } else if option == .ReviewSummary {
                    NavigationLink(destination: ScreeningReviewSummaryView()) {
                        Text(option.title)
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(.leading, 30)
                            .padding(.all, 5)
                    }
                }
                
            }.listStyle(SidebarListStyle())
             .frame(minWidth: 365)
             .scrollContentBackground(.hidden)
             .background(Color("ui-background"))

        
            Spacer().frame(maxHeight: 450)
            Button(action: {
                
            }) {
                Text("Preview")
                    .font(.custom("InriaSans-Regular", size: 26))
                    .foregroundColor(.white)
                    .frame(width: 150, height: 40)
                    .background(Color.gray).cornerRadius(5)

            }
            Spacer().frame(maxHeight: 450)
        
        }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
         .background(Color("ui-background"))
    }
}

struct ScreeningTestScoresView: View {
    @StateObject var session: ScreeningSession
    @State private var searchText = ""
    @State private var isShowingTestScore = false

    var body: some View {
        NavigationView{
            SideBar(session: session)
                TestScoreView(session: session)
        }
       
    }
}

struct ScreeningTestScoresView_Previews: PreviewProvider {
    static var previews: some View {
        let session = ScreeningSession();
        session.loadData(bundleName: "modular")
        return ScreeningTestScoresView(session: session)
    }
}
