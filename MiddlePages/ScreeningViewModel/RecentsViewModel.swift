//  ContentView.swift
//  MiddlePages
//
//  Created by Luke Wangsness on 9/28/21.
//

import SwiftUI

#warning("TODO")
struct ScreeningRecents: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel
    @State private var isActive = false
    @State private var showProfile = false
    
    @State private var showAlert = false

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
        GeometryReader { geometry in
            Color.gradientBackground
            .ignoresSafeArea()
            VStack {
                HStack{
                    
                  exitButton
                    
                    Spacer()

//                    Menu ("Sort By"){
//                        firstName
//                        lastName
//                        dateOfBirth
//                    }
////                        Image(systemName: "arrow.up.arrow.down")
//
//                    .frame(maxWidth: 100)
//                    .font(.inriaSmall)
//                    .fontWeight(.bold)
//                    .padding(.vertical)
//                    .background(Color.gray.opacity(12))
//                    .foregroundColor(.white)
//                    .cornerRadius(30)
//                    .padding(.horizontal)
//                    .padding(.leading)
                }
                .frame(width: geometry.size.width, alignment: .topLeading)
                
                Spacer()
                
                if reports.count == 0 {
                    noSessionsView
                } else {
                    List(self.reports, selection: $select ) {
                        self.report($0)
                    }
                }
                
                NavigationLink(destination: RecentsModel(bundleName: "modular", showingScreening: $showScreenings, masterReports: $reports).environmentObject(sessionViewModel), isActive: self.$isActive) {
                    EmptyView()
                }
                .isDetailLink(false)
                Spacer()
                
                HStack{
//                    Button {
//                        showAlert = true
//                    } label: {
//                        Text("Delete All")
//                            .padding()
//                            .font(.inria)
//                            .fontWeight(.bold)
//                            .frame(maxWidth: 200)
//                            .background(Color("ui-background"))
//                            .foregroundColor(Color("ui-complement"))
//                            .padding(.horizontal)
//                    }
//                    .overlay(
//                            RoundedRectangle(cornerRadius: 30)
//                                .stroke(Color("ui-complement"), lineWidth: 5)
//                        )
//                    .padding(.leading, 50)
//                    Spacer()
                    Button {
                        self.isActive.toggle()
                    } label: {
                        Text("New Session")
                            .padding()
                            .font(.inria)
                            .fontWeight(.bold)
                            .frame(maxWidth: 250)
                            .background(Color("ui-complement"))
                            .foregroundColor(.white)
                            .cornerRadius(30)
                            .padding(.horizontal)
                    }
                }
                .frame(width: geometry.size.width, alignment: .bottom)

                .alert(isPresented: $showAlert) {
                    Alert(
                        title: Text("Delete All"),
                        message: Text("Are you sure you want to delete all content?"),
                        primaryButton: .destructive(Text("Delete")) {
                            reports.removeAll()
                        },
                        secondaryButton: .cancel(Text("Cancel"))
                    )
                }
            }
            
            
            .navigationTitle("Recent Screening Data")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    HStack {
                        
                        deleteButton
                            .padding(.horizontal, 20)
                    }
                    .font(.inriaSmall)
                }
                
            }
        }
    }
    
    
//    var sortByMenu: some View{
//        ZStack{
//            var firstName: some View {
//                Button {
//                    self.reports.sort { $0.profile.firstName < $1.profile.firstName }
//                } label: {
//                    Text("First Name")
//                }
//            }
//
//            var lastName: some View {
//                Button {
//                    self.reports.sort { $0.profile.lastName < $1.profile.lastName }
//                } label: {
//                    Text("Last Name")
//                }
//            }
//
//            var dateOfBirth: some View {
//                Button {
//                    self.reports.sort { $0.profile.birthday < $1.profile.birthday }
//                } label: {
//                    Text("Date of Birth")
//                }
//            }
//
//
//        }
//    }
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


//COMPONENTS

extension ScreeningRecents{
    var exitButton: some View{
        
        Button {
            showScreenings = false
        } label: {
            Text("Exit")
        }
        .frame(maxWidth: 100)
        .font(.inriaSmall)
        .fontWeight(.bold)
        .padding(.vertical)
        .background(Color.gray.opacity(12))
        .foregroundColor(.white)
        .cornerRadius(30)
        .padding(.horizontal)
        .padding(.leading)
    }
}

extension ScreeningRecents{
    var noSessionsView: some View{
        VStack{
            Text("Welcome!")
                .font(.inriaBold)
            Image("CongratulationsPageAnimation14")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 350, height: 350)
                .shadow(radius: 4)
            Text("No recent sessions found")
                .font(.inriaBold)
            
        }
    }
}

extension ScreeningRecents{
    var newSession: some View{
        Button {
            self.isActive.toggle()
        } label: {
            Text("New Session")
                .padding()
                .font(.inria)
                .fontWeight(.bold)
                .frame(maxWidth: 250)
                .background(Color("ui-complement"))
                .foregroundColor(.white)
                .cornerRadius(30)
                .padding(.horizontal)
        }
        .padding(.trailing, 50)
    }
    
    }


struct ScreeningRecents_Previews: PreviewProvider {
    static var previews: some View {
        ScreeningRecents(showScreenings: .constant(true))
            .environmentObject(SessionViewModel())
    }
}


////  ContentView.swift
////  MiddlePages
////
////  Created by Luke Wangsness on 9/28/21.
////
//
//import SwiftUI
//
//#warning("TODO")
//struct ScreeningRecents: View {
//    @State private var isActive = false
//    @State private var showProfile = false
//
//    private var editing: Bool {
//        return select.count > 0;
//    }
//
//    @State private var reports: [ScreeningReport] = [];
//    @State private var select: Set<ScreeningReport> = Set();
//
//    @Binding var showScreenings: Bool
//
//    init(showScreenings: Binding<Bool> = .constant(true)) {
//        self._showScreenings = showScreenings;
//    }
//
//    private func report(_ x : ScreeningReport) -> some View {
//        Text(x.profile.firstName + " " + x.profile.lastName)
//    }
//
//    var content: some View {
//        VStack {
//            if reports.count == 0 {
//                  Text("No recent sessions found")
//
//            } else {
//                List(self.reports, selection: $select ) {
//                    self.report($0)
//                }
//            }
//
//            NavigationLink(destination: ScreeningView(bundleName: "modular", showingScreening: $showScreenings, masterReports: $reports), isActive: self.$isActive) {
//                EmptyView()
//            }
//            .isDetailLink(false)
//        }
//        .navigationTitle("Recent Screening Data")
//        .navigationBarTitleDisplayMode(.inline)
//        .toolbar {
//            ToolbarItem(placement: .navigationBarLeading) {
//                HStack {
//                    Button {
//                        showScreenings = false
//                    } label: {
//                        Text("Exit")
//                    }
//
//                    Menu ("Sort By"){
//                        firstName
//                        lastName
//                        dateOfBirth
//                    }
//                    deleteButton
//                        .padding(.horizontal, 20)
//                }
//                .font(.inriaSmall)
//            }
//
//            ToolbarItem(placement: .navigationBarTrailing) {
//                HStack {
//                    deleteAll
//                        .padding(.horizontal, 20)
//                    new
//                }
//                .font(.inriaSmall)
//            }
//        }
//    }
//
//    var body: some View {
//        if #available(iOS 16.0, *) {
//           NavigationStack {
//               self.content
//                   .environment(\.rootPresentationMode, self.$isActive)
//           }
//        } else {
//           // Fallback on earlier versions
//           NavigationView {
//               self.content
//                   .navigationViewStyle(StackNavigationViewStyle())
//                   .environment(\.rootPresentationMode, self.$isActive)
//           }
//        }
//
//    }
//
//    var new: some View {
//        Button {
//            self.isActive.toggle()
//        } label: {
//            Text("New")
//        }
//    }
//
//    var deleteAll: some View {
//        Button {
//            reports.removeAll();
//        } label: {
//            Text("Delete All")
//        }
//    }
//
//    var firstName: some View {
//        Button {
//            self.reports.sort { $0.profile.firstName < $1.profile.firstName }
//        } label: {
//            Text("First Name")
//        }
//    }
//
//    var lastName: some View {
//        Button {
//            self.reports.sort { $0.profile.lastName < $1.profile.lastName }
//        } label: {
//            Text("Last Name")
//        }
//    }
//
//    var dateOfBirth: some View {
//        Button {
//            self.reports.sort { $0.profile.birthday < $1.profile.birthday }
//        } label: {
//            Text("Date of Birth")
//        }
//    }
//
//    var deleteButton: some View {
//        if !editing {
//            return Button(action: {}) {
//                Text("")
//            }
//        } else {
//            return Button {
//                self.reports.removeAll(where: {self.select.contains($0)})
//            } label: {
//                Text("Delete Selected")
//            }
//        }
//    }
//}
//
///* Code to pop to root view from:
// * https://stackoverflow.com/questions/57334455/swiftui-how-to-pop-to-root-view
// */
//struct RootPresentationModeKey: EnvironmentKey {
//    static let defaultValue: Binding<RootPresentationMode> = .constant(RootPresentationMode())
//}
//
//extension EnvironmentValues {
//    var rootPresentationMode: Binding<RootPresentationMode> {
//        get { return self[RootPresentationModeKey.self] }
//        set { self[RootPresentationModeKey.self] = newValue }
//    }
//}
//
//typealias RootPresentationMode = Bool
//
//extension RootPresentationMode {
//
//    public mutating func dismiss() {
//        print(self)
//        self.toggle()
//    }
//
//}
//
//struct ScreeningRecents_Previews: PreviewProvider {
//    static var previews: some View {
//        ScreeningRecents(showScreenings: .constant(true))
//    }
//}
