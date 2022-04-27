//
//  SelectCategoriesView.swift
//  MiddlePages
//
//  Created by Luke Wangsness on 10/3/21.
//

import SwiftUI

struct SelectCategoriesView: View {
    
    @State private var isShowingProfileView = false
    @EnvironmentObject var recentScreenings: RecentScreenings
    
    var ageLimitImage: String
    var timeLimitImage: String
    
    // TODO: get from model
    private let categories = ["Semantics - Body parts - 1/4", "Semantics - Categories - 1/3", "Function and Question Comprehension - 2/8", "Prepositions - 2/8", "Category Associations - 1/2"]
    
    var body: some View {
        VStack {
//            NavigationLink(destination: ProfilePage(ageLimitImage: ageLimitImage, timeLimitImage: timeLimitImage, show: $isShowingProfileView, screeningAdded: false), isActive: $isShowingProfileView) {
//                EmptyView()
//            }
//            .isDetailLink(false)
            NavigationLink(destination: ChildProfile(ageLimitImage: ageLimitImage, timeLimitImage: timeLimitImage, show: $isShowingProfileView, screeningAdded: false, profileData: nil, mode: EditMode.inactive), isActive: $isShowingProfileView) {
                EmptyView()
            }
            .isDetailLink(false)
            Divider()
            ForEach(categories, id:\.self) { category in
                VStack {
                    CategoryRow(category: category)
                    Divider()
                }
            }
            Spacer()
        }
        .padding(.horizontal)
        .navigationTitle("Select Screening Categories")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
//                    recentScreenings.createNewScreening(dateOfBirth: "Oct 11, 2021", screeningDate: "Oct 11, 2021", age: 0, timeLimitImage: timeLimitImage, ageImage: ageLimitImage)
                    isShowingProfileView.toggle()
                } label: {
                    Text("Next")
                }
            }
        }
    }
}

struct CategoryRow: View {
    var category: String
    @State var isOn: Bool = true
    
    var body: some View {
        HStack {
            Text(category)
            Spacer()
            Toggle("", isOn: $isOn)
        }
    }
}

//struct SelectCategoriesView_Previews: PreviewProvider {
//    static var previews: some View {
//        SelectCategoriesView()
//    }
//}
