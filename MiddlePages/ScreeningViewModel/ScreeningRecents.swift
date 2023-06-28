//
//  ContentView.swift
//  MiddlePages
//
//  Created by Luke Wangsness on 9/28/21.
//

import SwiftUI

#warning("TODO")
struct ScreeningRecents: View {
    @State private var isActive = false
    @State private var showProfile = false
    
    private var editing: Bool {
        return select.count > 0;
    }
    
    @State private var reports: [ScreeningReport] = [];
    @State private var select: Set<ScreeningReport> = Set();
    
    @Binding var showScreenings: Bool
    
    init(showScreenings: Binding<Bool> = .constant(true)) {
        self._showScreenings = showScreenings;
    }
     
    private func report(_ x : ScreeningReport) -> some View {
        Text(x.profile.firstName + " " + x.profile.lastName)
    }
    
    var content: some View {
        VStack {
            if reports.count == 0 {
                Text("No recent sessions found")
            } else {
                List(self.reports, selection: $select ) {
                    self.report($0)
                }
            }
            
            NavigationLink(destination: ScreeningView(bundleName: "modular", showingScreening: $showScreenings, masterReports: $reports), isActive: self.$isActive) {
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
                    
                    Menu ("Sort By"){
                        firstName
                        lastName
                        dateOfBirth
                    }
                    deleteButton
                        .padding(.horizontal, 20)
                }
                .font(.inriaSmall)
            }
            
            ToolbarItem(placement: .navigationBarTrailing) {
                HStack {
                    deleteAll
                        .padding(.horizontal, 20)
                    new
                }
                .font(.inriaSmall)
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
            reports.removeAll();
        } label: {
            Text("Delete All")
        }
    }
    
    var firstName: some View {
        Button {
            self.reports.sort { $0.profile.firstName < $1.profile.firstName }
        } label: {
            Text("First Name")
        }
    }
    
    var lastName: some View {
        Button {
            self.reports.sort { $0.profile.lastName < $1.profile.lastName }
        } label: {
            Text("Last Name")
        }
    }
    
    var dateOfBirth: some View {
        Button {
            self.reports.sort { $0.profile.birthday < $1.profile.birthday }
        } label: {
            Text("Date of Birth")
        }
    }
    
    var deleteButton: some View {
        if !editing {
            return Button(action: {}) {
                Text("")
            }
        } else {
            return Button {
                self.reports.removeAll(where: {self.select.contains($0)})
            } label: {
                Text("Delete Selected")
            }
        }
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
