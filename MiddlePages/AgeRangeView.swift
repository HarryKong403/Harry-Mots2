//
//  AgeRangeView.swift
//  MiddlePages
//
//  Created by Luke Wangsness on 9/28/21.
//

import SwiftUI

struct AgeRangeView: View {
    @State private var isShowingTimeLimitView = false
    @State private var ageRangeImage: String = ""
    
    var body: some View {
        VStack {
            NavigationLink(destination: TimeLimitView(ageRangeImage: ageRangeImage), isActive: $isShowingTimeLimitView) {
                EmptyView()
            }
            .isDetailLink(false)
            Text("Select Age Range")
                .font(.system(size: 72))
                .padding(50)
            topRow
            bottomRow
            Spacer()
        }
        .navigationTitle("Select Age Range")
    }
    
    var topRow: some View {
        HStack {
            // TODO: replace duplicate with 1-2 age range
            ForEach(["SLPS_Age2_4", "SLPS_Age2_3", "SLPS_Age4_5"], id: \.self) { name in
                Button {
                    ageRangeImage = name
                    isShowingTimeLimitView.toggle()
                } label: {
                    Image(name)
                        .resizable()
                        .scaledToFit()
                }
                .frame(width: 150, height: 150)
                .padding(50)
            }
        }
        .padding()
    }
    
    var bottomRow: some View {
        HStack {
            ForEach(["SLPS_Age6_7", "SLPS_Age8_9", "SLPS_Age10+"], id: \.self) { name in
                Button {
                    ageRangeImage = name
                    isShowingTimeLimitView.toggle()
                } label: {
                    Image(name)
                        .resizable()
                        .scaledToFit()
                }
                .frame(width: 150, height: 150)
                .padding(50)
            }
        }
        .padding()
    }
}

struct AgeRangeView_Previews: PreviewProvider {
    static var previews: some View {
        AgeRangeView()
    }
}
