//
//  FinalReportView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 7/20/23.
//

import SwiftUI

struct FinalReportView: View {
    var body: some View {
        VStack {
            Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            Spacer()
            HStack {
                Spacer()
                VStack {
                    Image(systemName: "icloud.and.arrow.up.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    Text("Upload to Server")
                        .font(.custom("InriaSans-Bold", size: 18))
                }.onTapGesture {
                    //Implement functionality
                }
                Spacer()
                VStack {
                    Image(systemName: "icloud.and.arrow.down.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    Text("Download")
                        .font(.custom("InriaSans-Bold", size: 18))
                }.onTapGesture {
                    //Implement functionality
                }
                Spacer()
                VStack {
                    Image(systemName: "envelope.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                    Text("Email")
                        .font(.custom("InriaSans-Bold", size: 18))
                }.onTapGesture {
                    //Implement functionality
                }
                Spacer()
            }.padding()
        }
    }
}

struct FinalReportView_Previews: PreviewProvider {
    static var previews: some View {
        FinalReportView()
    }
}
