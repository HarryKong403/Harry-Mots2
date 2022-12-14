//
//  ContentView.swift
//  MiddlePages
//
//  Created by Luke Wangsness on 9/28/21.
//

import SwiftUI

struct RecentScreeningView: View {
    @State private var isActive = false
    @State private var showProfile = false
    @State var temp = ""
    
    @State var editMode = EditMode.inactive
//    @Environment(\.editMode) var editMode = EditMode.inactive
    
    @State private var select: String? = nil
    
    @Binding var showScreenings: Bool
    
    init(showScreenings: Binding<Bool>) {
        self._showScreenings = showScreenings
    }
    
    init() {
        self._showScreenings = .constant(false);
    }
    
    var content: some View {
        VStack {
            Text("No recent sessions found")
            
            NavigationLink(destination: ScreeningView(bundleName: "modular"), isActive: self.$isActive) {
                EmptyView()
            }
            .isDetailLink(false)
        }
        .navigationTitle("Recent Screening Data")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                HStack {
                    Button {
                        showScreenings = false
                    } label: {
                        Text("Exit")
                    }
//                        NavigationLink(destination: HomeView()) {
//                            Text("Exit")
//                        }
//                        .isDetailLink(false)
                    Menu ("Sort By"){
                        firstName
                        lastName
                        dateOfBirth
                    }
                    deleteButton
                        .padding(.horizontal, 20)
                }

            }
            ToolbarItem(placement: .navigationBarTrailing) {
                HStack {
                    editButton
                        .padding(.horizontal, 20)
                    deleteAll
                        .padding(.horizontal, 20)
                    new
                }
            }
        }
    }
    
    var body: some View {
        if #available(iOS 16.0, *) {
           NavigationStack {
               self.content
                   .environment(\.rootPresentationMode, self.$isActive)
           }
        } else {
           // Fallback on earlier versions
           NavigationView {
               self.content
                   .navigationViewStyle(StackNavigationViewStyle())
                   .environment(\.rootPresentationMode, self.$isActive)
           }
        }
       
    }
    
    var new: some View {
        Button {
            self.isActive.toggle()
        } label: {
            Text("New")
        }
    }
    
    var deleteAll: some View {
        Button {
//            recentScreenings.screenings.removeAll();
        } label: {
            Text("Delete All")
        }
    }
    
    var firstName: some View {
        Button {
//            recentScreenings.screenings.sort { $0.info.childFirstName < $1.info.childFirstName }
        } label: {
            Text("First Name")
        }
    }
    
    var lastName: some View {
        Button {
//            recentScreenings.screenings.sort { $0.info.childlastName < $1.info.childlastName }
        } label: {
            Text("Last Name")
        }
    }
    
    var dateOfBirth: some View {
        Button {
//            recentScreenings.screenings.sort { $0.info.Birthdate.compare($1.info.Birthdate) == .orderedAscending }
        } label: {
            Text("Date of Birth")
        }
    }
    
    var editButton: some View {
        if editMode == .inactive {
            return Button(action: {
                editMode = .active
            }) {
                Text("Edit")
            }
        }
        else {
            return Button(action: {
                editMode = .inactive
            }) {
                Text("Done")
            }
        }
    }
    
    var deleteButton: some View {
        if editMode == .inactive {
            return Button(action: {}) {
                Text("")
            }
        } else {
            return Button(action: deleteScreenings) {
                Text("Delete Selected")
            }
        }
    }
    
    private func delete(with indexSet: IndexSet) {

    }
    
    private func deleteScreenings() {

    }
}

/* Code to pop to root view from:
 * https://stackoverflow.com/questions/57334455/swiftui-how-to-pop-to-root-view
 */
struct RootPresentationModeKey: EnvironmentKey {
    static let defaultValue: Binding<RootPresentationMode> = .constant(RootPresentationMode())
}

extension EnvironmentValues {
    var rootPresentationMode: Binding<RootPresentationMode> {
        get { return self[RootPresentationModeKey.self] }
        set { self[RootPresentationModeKey.self] = newValue }
    }
}

typealias RootPresentationMode = Bool

extension RootPresentationMode {
    
    public mutating func dismiss() {
        print(self)
        self.toggle()
    }
}
