//
//  CongratulationsPageView.swift
//  MiddlePages
//
//  Created by Janeta Paul Vincent Paul on 7/20/22.
//

import SwiftUI

struct CongratulationsPageView: View {
    
    @StateObject private var viewModel = CongratulationsPageViewModel()
    
    var body: some View {
        ZStack{
            Image("congratulationsBackground")
                .resizable()
                .ignoresSafeArea()
            
            VStack{
                NavigationLink(destination: ReportView(), isActive: $viewModel.showReport) {
                    EmptyView()
                }
                .isDetailLink(false)
                //Spacer()
                VStack{
                    
                    Text("Test Completed")
                        .font(.largeTitle)
                    Button{
                        viewModel.showReport = true
                    } label: {
                        Text("View Report")
                            .padding(.horizontal)
                    }
                    .foregroundColor(.white)
                    .scaledToFit()
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(20)
                    
                }
                .padding()
                VStack{
                    CongratulationsAnimationView()
                }
                .padding()
                
                
            }
            //.frame(width: .maxWidth, height: .maxHeight)
            .navigationBarHidden(true)
            .onAppear {
                viewModel.displayReportPageWithDelay()
            }
            
        }//Zstack
       
    }
}

struct CongratulationsPageView_Previews: PreviewProvider {
    static var previews: some View {
        CongratulationsPageView()
    }
}
