//
//  ScreeningTestScores.swift
//  MiddlePages
//
//  Created by yasmin aref on 7/19/23.
//

import SwiftUI

struct ReportMenuView: View {
    @StateObject var session: SessionModel
    @State private var searchText = ""
    @State private var isShowingTestScore = false
    @StateObject var orderModel: ConfigureOrderViewModel = ConfigureOrderViewModel(OrderItems: [ConfigureOrderModel(name: "Run")])
    

    var body: some View {
 
        NavigationView {
            ZStack{
                Color.gradientBackground.ignoresSafeArea()
                VStack(spacing: 20) {
                    Text("Construct Your Report")
                        .font(.inriaBold)
                    Text("Go Through Each Module to Customize the Elements in Your Final Report")
                        .font(.inriaBoldSubtitle)
                        .foregroundColor(Color.gray)
                        .multilineTextAlignment(.center)
                        .frame(width: 700)
                        .padding(.bottom, 50)
                    
                    testScoreButton
                    
                    configureGraph
                    
                    summaryButton
                    
                    configureOrder
                    
                    previewButton
    
                    
                }
            }
        TestScoresView(session: session)
                    .padding(.top, -60)
        }.navigationViewStyle(StackNavigationViewStyle())
    }
}

extension ReportMenuView{
    var testScoreButton: some View{
            NavigationLink(destination: TestScoresView(session: session)) {
                ZStack {
                    HStack(spacing: 20){
                        Image(systemName: "book.circle")
                            .resizable()
                            .frame(width: 50, height: 50, alignment: .center)
                        
                        Text("View Test Scores")
                            .font(.custom("InriaSans-Regular", size: 36))
                    }.frame(width: 390, alignment: .leading)
                }
                .foregroundColor(.white)
                .frame(width: 650, height: 120)
                .background(Color.gray).cornerRadius(30)
            }
        }
    }

extension ReportMenuView{
    var configureGraph: some View{
        NavigationLink(destination: ConfigureReportView(session:session)) {
            ZStack {
                HStack(spacing: 20){
                    Image(systemName: "chart.line.uptrend.xyaxis.circle")
                        .resizable()
                        .frame(width: 50, height: 50, alignment: .center)
                    Text("Configure Graphs")
                        .font(.custom("InriaSans-Regular", size: 36))
                }.frame(width: 390, alignment: .leading)
            }
            .foregroundColor(.white)
            .frame(width: 650, height: 120)
            .background(Color.gray).cornerRadius(30)
        }
    }
}

extension ReportMenuView{
    var summaryButton: some View{
            NavigationLink(destination: ReviewSummaryView(session: session)) {
                ZStack {
                    HStack(spacing: 20){
                        Image(systemName: "square.and.pencil.circle")
                            .resizable()
                            .frame(width: 50, height: 50)
                        Text("Fill-Out Summaries")
                            .font(.custom("InriaSans-Regular", size: 36))
                    }.frame(width: 390, alignment: .leading)
                }
                .foregroundColor(.white)
                .frame(width: 650, height: 120)
                .background(Color.gray).cornerRadius(30)
            }
    }
}

extension ReportMenuView {
    var configureOrder: some View {
        NavigationLink(destination: ConfigureOrderView(orderModel: orderModel, session: session)) {
            ZStack {
                HStack(spacing: 20){
                    Image(systemName: "list.bullet.circle")
                        .resizable()
                        .frame(width: 50, height: 50)
                    Text("Configure Order")
                        .font(.custom("InriaSans-Regular", size: 36))
                }.frame(width: 390, alignment: .leading)
            }
             .foregroundColor(.white)
             .frame(width: 650, height: 120)
             .background(Color.gray).cornerRadius(30)
        }
    }
}
extension ReportMenuView{
    var previewButton: some View{
            NavigationLink(destination: FinalReportPreviewView(session: session)) {
                ZStack {
                    HStack(spacing: 20){
                        Image(systemName: "newspaper.circle")
                            .resizable()
                            .frame(width: 50, height: 50)
                        Text("Preview Final Report")
                            .font(.custom("InriaSans-Regular", size: 36))
                          
                    }.frame(width: 390, alignment: .leading)
                }
                .foregroundColor(.white)
                .frame(width: 650, height: 120)
                .background(Color.gray).cornerRadius(30)
            }

    }
}

struct ReportMenuView_Previews: PreviewProvider {
    static var previews: some View {
        let session = SessionModel();
        session.loadData(bundleName: "modular")
        return ReportMenuView(session: session)
    }
}



////
////  ScreeningTestScores.swift
////  MiddlePages
////
////  Created by Romaric Allahramadji on 6/13/23.
////
//
//import SwiftUI
//
//struct MenuView: View {
//    @StateObject var session: SessionModel
//    var body: some View {
//        VStack(spacing: 30) {
//            Image("CompanyLogo")
//                .resizable()
//                .scaledToFit()
//                .frame(width: 200)
//                .padding(.top)
//            List(ConfigureReportMenuModel.allCases, id: \.rawValue) { option in
//                if option == .TestScore {
//                    NavigationLink(destination: ReportView(session: session)) {
//                        Text(option.title)
//                            .padding(.leading, 30)
//                            .font(.custom("InriaSans-Regular", size: 24))
//                            .padding(.all, 5)
//                    }
//                } else if option == .AttentionEmotion {
//                    NavigationLink(destination: AttentionEmotionView(session: session)) {
//                        Text(option.title)
//                            .font(.custom("InriaSans-Regular", size: 24))
//                            .padding(.leading, 30)
//                            .padding(.all, 5)
//                    }
//                } else if option == .ReviewSummary {
//                    NavigationLink(destination: ReviewSummaryView(session: session)) {
//                        Text(option.title)
//                            .font(.custom("InriaSans-Regular", size: 24))
//                            .padding(.leading, 30)
//                            .padding(.all, 5)
//                    }
//                }
//
//            }
//             .frame(minWidth: 365)
//             .scrollContentBackground(.hidden)
//             .background(Color("ui-background"))
//
//
//            Spacer().frame(maxHeight: 450)
//            NavigationLink(destination: FinalReportPreviewView(session: session)) {
//                Text("Preview")
//                    .font(.custom("InriaSans-Regular", size: 36))
//                    .foregroundColor(.white)
//                    .frame(width: 150, height: 40)
//                    .background(Color.gray).cornerRadius(5)
//
//            }
//            Spacer().frame(maxHeight: 450)
//
//        }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
//         .background(Color("ui-background"))
//    }
//}
//
//struct ReportMenuView: View {
//    @StateObject var session: SessionModel
//    @State private var searchText = ""
//    @State private var isShowingTestScore = false
//
//    var body: some View {
//
//        NavigationView {
//
//            MenuView(session: session)
//
//            ReportView(session: session)
//                .padding(.top, -60)
//
//        }.navigationViewStyle(StackNavigationViewStyle())
//    }
//}
//
//struct ReportMenuView_Previews: PreviewProvider {
//    static var previews: some View {
//        let session = SessionModel();
//        session.loadData(bundleName: "modular")
//        return ReportMenuView(session: session)
//    }
//}
