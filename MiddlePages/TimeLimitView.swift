//
//  TimeLimitView.swift
//  MiddlePages
//
//  Created by Luke Wangsness on 9/30/21.
//

import SwiftUI

struct TimeLimitView: View {
    @EnvironmentObject var recentScreenings: RecentScreenings
    
    @State private var isShowingScreeningCategoriesView = false
    @State private var timeLimitImage: String = ""
    
//    @Binding var ageRangeImage: String
    var ageRangeImage: String
    
//    init(ageRangeImage: Binding<String>) {
//        self._ageRangeImage = ageRangeImage
//    }
    
    var body: some View {
        VStack {
            NavigationLink(destination: SelectCategoriesView(ageLimitImage: ageRangeImage, timeLimitImage: timeLimitImage), isActive: $isShowingScreeningCategoriesView) {
                EmptyView()
            }
            .isDetailLink(false)
            Text("Select Time Limit")
                .font(.system(size: 72))
                .padding(50)
            topRow
            bottomRow
            Text("For criterion-based test, choose unlimited")
                .font(.largeTitle)
                .padding(50)
        }
        .navigationTitle("Select Time Limit")
    }
    
    var topRow: some View {
        HStack {
            ForEach(["5min", "10min", "20min"], id: \.self) { name in
                Button {
                    timeLimitImage = name
                    isShowingScreeningCategoriesView.toggle()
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
            ForEach(["30min", "unlimited"], id: \.self) { name in
                Button {
                    timeLimitImage = name
                    isShowingScreeningCategoriesView.toggle()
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

//struct TimeLimitView_Previews: PreviewProvider {
//    static var previews: some View {
//        TimeLimitView()
//    }
//}
