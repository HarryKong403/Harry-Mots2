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
  
    @StateObject var session: SessionModel
    
    var body: some View {
        ZStack {
           Color("ui-background").ignoresSafeArea()
            VStack(alignment: .leading) {
                HStack {
                    if session.report.attentionSocialEmotionalFunctioningIsOptedOut {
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
                    CheckBoxViewModel(isChecked: $session.report.attentionSocialEmotionalFunctioningIsOptedOut)
                    Text("Opt-out")
                        .font(.custom("InriaSans-Regular", size: 26))
                        .onTapGesture {
                            session.report.attentionSocialEmotionalFunctioningIsOptedOut.toggle()
                        }
                }
                
                // Create a RichTextEditor entity here
                VStack {
                    // Rich text window editor
//                    EditorScreen(session: session, element: "attentionEmotionView")
                    
                    // Image insertion and display
                    Text("Attached Images:")
                        .font(.custom("InriaSans-bold", size: 26))
                        .frame(alignment: .leading)
                    ImagePickerView()
                }
                .disabled(session.report.attentionSocialEmotionalFunctioningIsOptedOut)
               
                
                Button(action: {
                    session.report.attentionSocialEmotionalFunctioningTextIsSaved.toggle()
                }) {
                    Text("Save")
                        .font(.custom("InriaSans-Regular", size: 36))
                        .foregroundColor(.white)
                        .frame(width: 695, height: 50)
                        .background(Color(red: 153/255, green: 153/255, blue: 153/255))
                        .cornerRadius(10)
                }
                .padding(.top, 10)
                .disabled(session.report.attentionSocialEmotionalFunctioningIsOptedOut)
                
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
        let session = SessionModel()
        session.loadData(bundleName: "modular")
        
        return  AttentionEmotionView(session: session)
            .previewDevice(PreviewDevice(rawValue: device))
            .previewDisplayName(device)
    }
}
