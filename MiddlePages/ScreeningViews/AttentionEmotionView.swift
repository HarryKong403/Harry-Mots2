//
//  AttentionEmotionView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 6/17/23.
//

import SwiftUI
import RichTextKit
import PhotosUI

struct AttentionEmotionView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var sessionViewModel: SessionViewModel
    
    var body: some View {
        ZStack {
           Color("ui-background").ignoresSafeArea()
            VStack(alignment: .leading) {
                HStack {
                    if sessionViewModel.attentionSocialEmotionalFunctioningIsOptedOut {
                        Text("Attention, Emotional and Social Functioning")
                            .font(.custom("InriaSans-bold", size: 26))
                            .foregroundColor(.gray)
                    } else {
                        Text("Attention, Emotional and Social Functioning")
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
                    
                    Spacer().frame(maxWidth: 28)
                    CheckBoxViewModel(isChecked: $sessionViewModel.attentionSocialEmotionalFunctioningIsOptedOut)
                    Text("Opt-out")
                        .font(.custom("InriaSans-Regular", size: 26))
                        .onTapGesture {
                            sessionViewModel.attentionSocialEmotionalFunctioningIsOptedOut.toggle()
                        }
                }
                
                // Create a RichTextEditor entity here
                VStack {
                    // Rich text window editor
//                    EditorScreen(element: "attentionEmotionView")
                    
                    // Image insertion and display
                    Text("Attached Images:")
                        .font(.custom("InriaSans-bold", size: 26))
                        .frame(alignment: .leading)
                    if #available(iOS 16.0, *) {
                        ImagePickerView()
                    } else {
                        // Fallback on earlier versions
                    }
                   
                }
                .disabled(sessionViewModel.attentionSocialEmotionalFunctioningIsOptedOut)
               
                
                Button(action: {
                    sessionViewModel.attentionSocialEmotionalFunctioningTextIsSaved.toggle()
                }) {
                    Text("Save")
                        .font(.custom("InriaSans-Regular", size: 36))
                        .foregroundColor(.white)
                        .frame(width: 695, height: 50)
                        .background(Color(red: 153/255, green: 153/255, blue: 153/255))
                        .cornerRadius(10)
                }
                .padding(.top, 10)
                .disabled(sessionViewModel.attentionSocialEmotionalFunctioningIsOptedOut)
                
               Spacer()
            }
        }
            
    }
}


struct AttentionEmotionView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            previewForDevice("iPad mini (6th generation)")
            previewForDevice("iPad Air (5th generation)")
            previewForDevice("iPad Pro (11-inch) (4th generation)")
            // Add more preview functions for additional devices
        }
    }
    
    static func previewForDevice(_ device: String) -> some View {
        AttentionEmotionView()
            .environmentObject(SessionViewModel())
            .previewDevice(PreviewDevice(rawValue: device))
            .previewDisplayName(device)
    }
}
