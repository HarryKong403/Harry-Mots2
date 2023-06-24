//
//  AttentionEmotionView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 6/17/23.
//

import SwiftUI

struct AttentionEmotionView: View {
    @Environment(\.presentationMode) var presentationMode
    
    @State private var attentionSocialEmotionalFunctioningText = ""
    @State private var attentionIsOptedOut = false
  
    var body: some View {
        ZStack {
           Color("ui-background").ignoresSafeArea()
    
            VStack(alignment: .leading) {
                HStack {
                    Text("Configure Report")
                        .font(.custom("InriaSans-Regular", size: 40))
                        .padding(.vertical, 50)
                    
                    ZStack {
                        Circle()
                            .fill(Color.orange)
                            .frame(maxWidth: 30)
                            .padding(.top, 5)
                        Text("i")
                            .bold()
                            .font(.custom("InriaSans-Regular", size: 20))
                            .foregroundColor(.white)
                            .padding(.top, 5)

                    }.padding(.leading, 5)
                    
                    Spacer().frame(maxWidth: 300)
                    Button(action:  {
                        presentationMode.wrappedValue.dismiss()
                    }, label: {
                      Image(systemName: "multiply")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20)
                            .foregroundColor(.primary)
                            .padding(EdgeInsets(top: 0, leading: 30, bottom: 125, trailing: 0))
                        
                    })
                    
                }
                
                HStack {
                    if attentionIsOptedOut {
                        Text("Attention, Social & Emotional Functioning")
                            .font(.custom("InriaSans-bold", size: 26))
                            .foregroundColor(.gray)
                    } else {
                        Text("Attention, Social & Emotional Functioning")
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
                    
                    Spacer().frame(maxWidth: 50)
                    ScreeningCheckBoxView(isChecked: $attentionIsOptedOut)
                    Text("Opt-out")
                        .font(.custom("InriaSans-Regular", size: 26))
                }
                
                ZStack(alignment: .topLeading) {
                    if attentionSocialEmotionalFunctioningText.isEmpty {
                        Text("Type here...")
                            .foregroundColor(.gray)
                            .padding(EdgeInsets(top: 8, leading: 4, bottom: 0, trailing: 0))
                    }
                    TextEditor(text: $attentionSocialEmotionalFunctioningText)
                        .foregroundColor(.primary)
                }
                .scrollContentBackground(.hidden)
                .frame(width: 695, height: 200)
                .background(Color("ui-commentBackground"))
                .cornerRadius(5)
                .foregroundColor(.blue)
                .disabled(attentionIsOptedOut)
               Spacer()
     
            }
        }
            
    }
}

struct AttentionEmotionView_Previews: PreviewProvider {
    static var previews: some View {
        AttentionEmotionView()
    }
}
