//
//  ContentView.swift
//  slps2V2
//
//  Created by Edmond Lin on 8/29/21.
//

import SwiftUI
import AVFoundation


struct HomePage: View {
    @State private var isHidden = false
    @State private var isToggle = false

    @State var showScreenings = false
    @State var showInfo = false
    @State var showButtonsView = false

    var body: some View {
//        NavigationView {
        if showScreenings {
            ScreeningRecents(showScreenings: $showScreenings)
        } else if showButtonsView {
            ButtonsView()

        } else {
            ZStack {
                LinearGradient(gradient: Gradient(colors:
                               [Color("ui-control"), Color("ui-background")]),
                               startPoint: .topLeading,
                               endPoint: .bottomTrailing).ignoresSafeArea() 
                VStack {
                    Text("OT Screener II")
                        .font(.inriaBold)
                    Text("Comprehensive Screening for Gross and Fine Motor Skills by NeuroLeap")
                        .font(.inria)
                        .multilineTextAlignment(.center)

                    Image("ui-homepage")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .padding()
                }
                .ignoresSafeArea(edges: .bottom)

                VStack {
                    Spacer()
                    HStack {
                        settingsButton
                        
                        Spacer()
                        playButton
                        
                        Spacer()
                        
                        infoButton
                    }//end of hstack
                    .offset(y:7)
                    .padding(.horizontal, 50)
                }// end of vstack
            }// end of zstack
           // .environmentObject(model)
            .sheet(isPresented: $showInfo) {
              InformationView(showInfo: $showInfo)
            }//end of sheet
        }//end of else
    }//end of body
}//end of view

    //COMPONENTS

extension HomePage{
    var settingsButton: some View{
        Button(action: {
            self.showButtonsView.toggle()
        }, label: {
            Image("setting")
            .resizable()
            .scaledToFill()
            .frame(width: 110, height:110)
        })
    }
}

extension HomePage{
    var playButton: some View{
        Button(action: {
            self.showScreenings.toggle()
        }, label: {
            Image("play")
            .resizable()
            .scaledToFill()
            .frame(width: 110, height:110)
        })
    }
}

extension HomePage{
    var infoButton: some View{
        Button(action: {
          self.showInfo.toggle()
        }, label: {
            Image("info")
            .resizable()
            .scaledToFill()
            .frame(width: 110, height:110)
        })
    }
}

struct HomePage_Previews: PreviewProvider {
    static var previews: some View {
        HomePage()
    }
}
