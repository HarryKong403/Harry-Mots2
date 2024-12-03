//
//  BatteryView.swift
//  MiddlePages
//
//  Created by Ashani Sinha on 6/17/24.
//

import SwiftUI

struct BatteryView: View {
    let sensorName: String
    let sensorValue: Int
    let images: [String]
    
    var body: some View {
        HStack {
            Text(sensorName)
                .font(.inria)
                .foregroundStyle(Color.black)
         //   Text(String(sensorValue))
            if sensorValue >= 60 && sensorValue <= 100  {
                Image(images[0])
                    .resizable()
                    .scaledToFit()
                    .frame(width: 60, height: 60) // Adjust the size as needed
//                    .overlay(
//                        Color.gray.opacity(0.2) // Clear overlay to remove the white background
//                      )
            } else if sensorValue >= 30  && sensorValue < 60  {
                Image(images[1])
                    .resizable()
                    .scaledToFit()
                    .frame(width: 60, height: 60) // Adjust the size as needed
//                    .overlay(
//                        Color.gray.opacity(0.2) // Clear overlay to remove the white background
//                      )
            } else {
                Image(images[2])
                    .resizable()
                    .scaledToFit()
                    .frame(width: 60, height: 60) // Adjust the size as needed
//                    .overlay(
//                        Color.gray.opacity(0.2) // Clear overlay to remove the white background
//                      )
            }
        }
        .overlay {
            Text(String(sensorValue))
                .offset(CGSize(width: 60, height: 0))
        }
        .padding(32)
        .background(Color.white)
        .edgesIgnoringSafeArea(.all)
    }
}
