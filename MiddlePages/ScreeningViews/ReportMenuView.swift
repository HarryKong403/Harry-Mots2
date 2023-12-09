//
//  ScreeningTestScores.swift
//  MiddlePages
//
//  Created by yasmin aref on 7/19/23.
//

import SwiftUI

struct ReportMenuView: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel
    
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
                        .padding(.bottom, 100)
          
                    testScoreButton
                    
                    configureGraph
                    
                    summaryButton
                    
                    configureOrder
                    
                    previewButton
                    Spacer()
                }
            }
        }.navigationViewStyle(StackNavigationViewStyle())
    }
}

extension ReportMenuView{
    var testScoreButton: some View {
        NavigationLink(destination: TestScoresView().environmentObject(sessionViewModel)) {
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
                .frame(width: 650, height: 80)
                .background(Color.gray).cornerRadius(15)
            }
        }
    }

extension ReportMenuView{
    var configureGraph: some View{
        NavigationLink(destination: ConfigureReportView().environmentObject(sessionViewModel)) {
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
            .frame(width: 650, height: 80)
            .background(Color.gray).cornerRadius(15)
        }
    }
}

extension ReportMenuView{
    var summaryButton: some View{
            NavigationLink(destination: ReviewSummaryView()) {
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
                .frame(width: 650, height: 80)
                .background(Color.gray).cornerRadius(10)
            }
    }
}

extension ReportMenuView {
    var configureOrder: some View {
        NavigationLink(destination: ConfigureOrderView()) {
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
             .frame(width: 650, height: 80)
             .background(Color.gray).cornerRadius(10)
        }
    }
}
extension ReportMenuView{
    var previewButton: some View{
        NavigationLink(destination: FinalReportPreviewView().environmentObject(sessionViewModel)) {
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
                .frame(width: 650, height: 80)
                .background(Color.gray).cornerRadius(10)
            }

    }
}

#Preview {
     ReportMenuView()
        .environmentObject(SessionViewModel())
}

