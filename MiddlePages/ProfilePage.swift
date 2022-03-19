//
//  ProfilePage.swift
//  MiddlePages
//
//  Created by Luke Wangsness on 10/7/21.
//

import SwiftUI

struct ProfilePage: View {
    @Environment(\.rootPresentationMode) private var rootPresentationMode: Binding<RootPresentationMode>
    @Binding var show: Bool
    @State private var name = ""
    @EnvironmentObject var recentScreenings: RecentScreenings
    
    var ageLimitImage: String
    var timeLimitImage: String
    @State private var date = "Oct 22, 2021"
    var hasbeenAdded = false
    
    init(ageLimitImage: String, timeLimitImage: String, show: Binding<Bool>, screeningAdded: Bool) {
        self.ageLimitImage = ageLimitImage
        self.timeLimitImage = timeLimitImage
        self._show = show
        hasbeenAdded = screeningAdded
    }
    
    var body: some View {
        VStack {
            TextField("Enter name: ", text: $name)
            TextField("Enter date of birth: ", text: $date)
        }
        .navigationTitle("Child Profile Page")
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                if !hasbeenAdded {
                    Button {
                        if self.rootPresentationMode.wrappedValue == false {
                            self.show = false
                        } else {
                            self.rootPresentationMode.wrappedValue.dismiss()
                        }
                    } label : {
                        Text("Back")
                    }
                }
               
            }
        }
    }
    
}

//struct ProfilePage_Previews: PreviewProvider {
//    static var previews: some View {
//        ProfilePage()
//    }
//}
