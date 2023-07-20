//
//  ScreeningTestScores.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 6/13/23.
//

import SwiftUI

struct MenuView: View {
    @StateObject var session: SessionModel
    var body: some View {
        VStack(spacing: 30) {
            Image("CompanyLogo")
                .resizable()
                .scaledToFit()
                .frame(width: 200)
                .padding(.top)
            List(ConfigureReportMenuModel.allCases, id: \.rawValue) { option in
                if option == .TestScore {
                    NavigationLink(destination: ReportView(session: session)) {
                        Text(option.title)
                            .padding(.leading, 30)
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(.all, 5)
                    }
                } else if option == .AttentionEmotion {
                    NavigationLink(destination: AttentionEmotionView(session: session)) {
                        Text(option.title)
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(.leading, 30)
                            .padding(.all, 5)
                    }
                } else if option == .ReviewSummary {
                    NavigationLink(destination: ReviewSummaryView(session: session)) {
                        Text(option.title)
                            .font(.custom("InriaSans-Regular", size: 24))
                            .padding(.leading, 30)
                            .padding(.all, 5)
                    }
                }
                
            }
             .frame(minWidth: 365)
             .scrollContentBackground(.hidden)
             .background(Color("ui-background"))

        
            Spacer().frame(maxHeight: 450)
            NavigationLink(destination: FinalReportPreviewView(session: session)) {
                Text("Preview")
                    .font(.custom("InriaSans-Regular", size: 36))
                    .foregroundColor(.white)
                    .frame(width: 150, height: 40)
                    .background(Color.gray).cornerRadius(5)

            }
            Spacer().frame(maxHeight: 450)
        
        }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
         .background(Color("ui-background"))
    }
}

struct ReportMenuView: View {
    @StateObject var session: SessionModel
    @State private var searchText = ""
    @State private var isShowingTestScore = false

    var body: some View {
 
        NavigationView {
            
            MenuView(session: session)
            
            ReportView(session: session)
                .padding(.top, -60)
             
        }.navigationViewStyle(StackNavigationViewStyle())
    }
}

struct ReportMenuView_Previews: PreviewProvider {
    static var previews: some View {
        let session = SessionModel();
        session.loadData(bundleName: "modular")
        return ReportMenuView(session: session)
    }
}
