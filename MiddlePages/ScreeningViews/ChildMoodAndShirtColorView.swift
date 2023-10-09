//
//  ChildMoodAndShirtColorView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 5/27/23.
//
// ChildMoodView.swift

import SwiftUI

struct ChildMoodAndShirtColorView: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel
    
    let moods = ["Happy", "Neutral", "Nervous", "Confident", "Sad", "Angry", "Excited", "Tired"]
    let shirtColors = ["Red", "Blue", "Green", "Yellow", "Orange", "Pink", "Purple", "White", "Black", "Gray"]

    var body: some View {
        ZStack {
            VStack {
                HStack {
                    Text("Child mood")
                        .font(.custom("Montserrat Regular", size: 20))
                    
                    Spacer().frame(minWidth: 310)
                    
                    Text("Shirt color")
                        .font(.custom("Montserrat Regular", size: 20))
                        .frame(maxWidth: .infinity, alignment: .leading)
                  
                }.padding(.leading, 20)
                HStack {
                    Menu {
                        Picker("Child Mood", selection: $sessionViewModel.selectedMood) {
                            ForEach(moods, id: \.self) {
                                Text("\($0)")
                            }
                        }
                    } label: {
                        HStack {
                            Text(sessionViewModel.selectedMood)
                                .font(.custom("Montserrat Regular", size: 16))
                                .foregroundColor(.black)
                                .padding()
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.black)
                                .padding(.trailing, 10)
                        }
                        .frame(width:280, height: 60)
                        .background(Color.white).cornerRadius(10)
                        .padding(.leading, 20)
                    }
                    
                    Spacer().frame(maxWidth: 130)
                    
                    Menu {
                        Picker("Select shirt color", selection: $sessionViewModel.selectedShirtColor) {
                            ForEach(shirtColors, id: \.self) {
                                Text("\($0)")
                            }
                        }
                        
                    } label: {
                        HStack {
                            Text(sessionViewModel.selectedShirtColor)
                                .font(.custom("Montserrat Regular", size: 16))
                                .foregroundColor(.black)
                                .padding()
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.black)
                                .padding(.trailing, 15)
                        }
                        .frame(width:280, height: 60)
                        .background(Color.white).cornerRadius(10)
                    }
                    Spacer()
                }
            }.frame(maxWidth: 730)
        }
    }
}

#Preview  {
    ChildMoodAndShirtColorView()
        .environmentObject(SessionViewModel())
}
 
