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
    @State private var attentionSocialEmotionalFunctioningTextIsSaved = false
    @State private var attentionIsOptedOut = false
  
    var body: some View {
        ZStack {
           Color("ui-background").ignoresSafeArea()
            VStack(alignment: .leading) {
                HStack {
//                    Text("Configure Report")
//                        .font(.custom("InriaSans-Regular", size: 40))
//                        .padding(.vertical, 50)
//
//                    ZStack {
//                        Circle()
//                            .fill(Color.orange)
//                            .frame(maxWidth: 30)
//                            .padding(.top, 5)
//                        Text("i")
//                            .bold()
//                            .font(.custom("InriaSans-Regular", size: 20))
//                            .foregroundColor(.white)
//                            .padding(.top, 5)
//
//                    }.padding(.leading, 5)
                    
                    Spacer().frame(maxWidth: 675)
                    Button(action:  {
                        presentationMode.wrappedValue.dismiss()
                    }, label: {
                      Image(systemName: "multiply")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20)
                            .foregroundColor(.primary)
                    })
                    
                }.padding(.bottom, 100)
                
                HStack {
                    if attentionIsOptedOut {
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
                        .disabled(attentionSocialEmotionalFunctioningTextIsSaved)
                }
                .scrollContentBackground(.hidden)
                .frame(width: 695, height: 200)
                .background(Color("ui-commentBackground"))
                .cornerRadius(5)
                .foregroundColor(.blue)
                .disabled(attentionIsOptedOut)
                .onTapGesture {
                    attentionSocialEmotionalFunctioningTextIsSaved.toggle()
                }
               
                
                Button(action: {
                    attentionSocialEmotionalFunctioningTextIsSaved.toggle()
                }) {
                    Text("Save")
                        .font(.custom("InriaSans-Regular", size: 36))
                        .foregroundColor(.white)
                        .frame(width: 695, height: 50)
                        .background(Color(red: 153/255, green: 153/255, blue: 153/255))
                        .cornerRadius(10)
                }
                .padding(.top, 10)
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
