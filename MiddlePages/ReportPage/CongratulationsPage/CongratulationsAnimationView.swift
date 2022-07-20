//
//  CongratulationsAnimationView.swift
//  MiddlePages
//
//  Created by Janeta Paul Vincent Paul on 7/20/22.
//

import SwiftUI

struct CongratulationsAnimationView: View {
    
    let arrayOfImagesToBeAnimated : [String] = ["CongratulationsPageAnimation1", "Beppe",  "CongratulationsPageAnimation2","CongratulationsPageAnimation3","CongratulationsPageAnimation4","CongratulationsPageAnimation5","CongratulationsPageAnimation6","CongratulationsPageAnimation7","CongratulationsPageAnimation8","CongratulationsPageAnimation9","CongratulationsPageAnimation10","CongratulationsPageAnimation11", "CongratulationsPageAnimation12", "CongratulationsPageAnimation13", "CongratulationsPageAnimation14", "CongratulationsPageAnimation15", "CongratulationsPageAnimation16", "CongratulationsPageAnimation17", "Beppe"]
    
    @StateObject var viewModel =  CongratulationsAnimationViewModel()
    
    var body: some View {
        Group{
            ZStack{
                switch viewModel.imageToBeAnimated {
                case Image("CongratulationsPageAnimation1"), Image("Beppe") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: -260, y: 260)
                case Image("CongratulationsPageAnimation2") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: -240, y: 240)
                case Image("CongratulationsPageAnimation3") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: -200, y: 220)
                case Image("CongratulationsPageAnimation4") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: -140, y: 170)
                case Image("CongratulationsPageAnimation5") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: -100, y: 170)
                case Image("CongratulationsPageAnimation6") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: -50, y: 170)
                case Image("CongratulationsPageAnimation7") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x:0, y: 170)
                case Image("CongratulationsPageAnimation8") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: 30, y: 210)
                case Image("CongratulationsPageAnimation9"), Image("CongratulationsPageAnimation10") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: 50, y: 260)
                case Image("CongratulationsPageAnimation11") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: -40, y: 260)
                case Image("CongratulationsPageAnimation12") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: -100, y: 270)
                case Image("CongratulationsPageAnimation13") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: -100, y: 260)
                case Image("CongratulationsPageAnimation14") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: -170, y: 270)
                case Image("CongratulationsPageAnimation15") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: -170, y: 260)
                case Image("animation16") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: -230, y: 260)
                case Image("CongratulationsPageAnimation17"), Image("Beppe-1") :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: -230, y: 270)
                default :
                    viewModel.imageToBeAnimated?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height:300)
                        .offset(x: -260, y: 260)
                    
                }//Switch
            }// Zstack
        }// Group
        .onAppear {
            viewModel.animate( arrayOfImages: arrayOfImagesToBeAnimated )
        }
        .onTapGesture {
            viewModel.animate( arrayOfImages: arrayOfImagesToBeAnimated )
        }
        
    }
}

struct CongratulationsAnimationView_Previews: PreviewProvider {
    static var previews: some View {
        CongratulationsAnimationView()
    }
}
