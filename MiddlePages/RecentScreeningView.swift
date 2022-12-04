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
    @StateObject var recentScreenings = RecentScreenings()
    
    @State private var selection = Set<Screening>()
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
            if (recentScreenings.screenings.isEmpty) {
                Text("No recent sessions found")
            }
            
            List(recentScreenings.screenings, children: \.sameChildScreenings) { screening in
                ZStack {
                    HStack {
                        if editMode == .active {
                            CheckMark(screening: screening, selection: selection)
                        }
                        ChildInfo(screening: screening)
                        Text("Score: 75%")
                            .padding()
                        Text("Number of tests: \((screening.sameChildScreenings?.count ?? 0) + 1)")
                            .padding()
                        if screening.isParent {
                            Spacer()
                            Image(screening.info.timeLimitImage)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 100, height: 100)
                            Image(screening.info.ageImage)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 100, height: 100)
                        }
                    }
                        .onTapGesture {
                            if !selection.contains(screening) {
                                selection.insert(screening)
                            } else {
                                selection.remove(screening)
                            }
                        }
//                        NavigationLink(destination: ProfilePage(ageLimitImage: screening.info.ageImage, timeLimitImage: screening.info.timeLimitImage, show: self.$showProfile, screeningAdded: true)) {
//                            EmptyView()
//                        }
                    NavigationLink(destination: ChildProfile(ageLimitImage: screening.info.ageImage, timeLimitImage: screening.info.timeLimitImage, show: self.$showProfile, screeningAdded: true, profileData: screening.info, mode: editMode)) {
                        EmptyView()
                    }
                    .hidden()
                }
            }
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
                   .environmentObject(recentScreenings)
           }
        } else {
           // Fallback on earlier versions
           NavigationView {
               self.content
                   .navigationViewStyle(StackNavigationViewStyle())
                   .environment(\.rootPresentationMode, self.$isActive)
                   .environmentObject(recentScreenings)
           }
        }
       
    }
    
    private func setCheckmarkName(screening: Screening) -> String {
        for s in self.selection {
            if s.id == screening.id {
                return "checkmark.circle"
            }
        }
        return "circle"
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
            recentScreenings.screenings.removeAll();
        } label: {
            Text("Delete All")
        }
    }
    
    var firstName: some View {
        Button {
            recentScreenings.screenings.sort { $0.info.childFirstName < $1.info.childFirstName }
        } label: {
            Text("First Name")
        }
    }
    
    var lastName: some View {
        Button {
            recentScreenings.screenings.sort { $0.info.childlastName < $1.info.childlastName }
        } label: {
            Text("Last Name")
        }
    }
    
    var dateOfBirth: some View {
        Button {
            recentScreenings.screenings.sort { $0.info.Birthdate.compare($1.info.Birthdate) == .orderedAscending }
        } label: {
            Text("Date of Birth")
        }
    }
    
    var editButton: some View {
        if editMode == .inactive {
            return Button(action: {
                editMode = .active
                self.selection.removeAll()
            }) {
                Text("Edit")
            }
        }
        else {
            return Button(action: {
                editMode = .inactive
                self.selection.removeAll()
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
        indexSet.forEach { recentScreenings.screenings.remove(at: $0) }
    }
    
    private func deleteScreenings() {
        for screening in selection {
            if let index = recentScreenings.screenings.lastIndex(where: { $0.id == screening.id })  {
                if recentScreenings.screenings[index].sameChildScreenings != nil {
                    var temp = recentScreenings.screenings[index].sameChildScreenings![0]
                    temp.sameChildScreenings = recentScreenings.screenings[index].sameChildScreenings?.filter( {$0.id != temp.id} )
                    if temp.sameChildScreenings?.count == 0 {
                        temp.sameChildScreenings = nil
                    }
                    temp.isParent = true
                    recentScreenings.screenings.insert(temp, at: index)
                    recentScreenings.screenings.remove(at: index + 1)
                } else {
                    recentScreenings.screenings.remove(at: index)
                }
            } else {
                for i in recentScreenings.screenings.indices {
                    if let sameIndex = recentScreenings.screenings[i].sameChildScreenings?.lastIndex(where: { $0.id == screening.id }) {
                        recentScreenings.screenings[i].sameChildScreenings?.remove(at: sameIndex)
                        if recentScreenings.screenings[i].sameChildScreenings?.count == 0 {
                            recentScreenings.screenings[i].sameChildScreenings = nil
                        }
                    }
                }

            }
        }
        self.selection.removeAll()
    }
}

extension Set where Element == Screening {
    func containsScreening(_ screening: Screening) -> Bool {
        for s in self {
            if s.id == screening.id {
                return true
            }
        }
        return false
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
//struct ContentView_Previews: PreviewProvider {
//    static var previews: some View {
//        let recentScreenings = RecentScreenings()
//        RecentScreeningView(recentScreenings: recentScreenings)
//    }
//}


//ForEach(recentScreenings.screenings) { screening in
//    NavigationLink(destination: ProfilePage(ageLimitImage: screening.ageImage, timeLimitImage: screening.timeLimitImage, show: self.$showProfile, screeningAdded: true), isActive: self.$showProfile) {
//        HStack {
//            if editMode == .active {
//                Image(systemName: selection.contains(screening) ? "checkmark.circle" : "circle")
//                    .font(.title)
//                    .foregroundColor(.blue)
//            }
//            VStack(alignment: .leading) {
//                Text("First Name: " + screening.firstName)
//                Text("Last Name: " + screening.lastName)
//                Text("Date of Birth: " + dateFormatter.string(from: screening.dateOfBirth))
//                Text("Screening Date: " + dateFormatter.string(from: screening.screeningDate))
//                Text("Student Age: \(screening.age)")
//            }
//            .padding()
//            Text("Score: 75%")
//                .padding()
//            Text("Number of tests: \((screening.sameChildScreenings?.count ?? 0) + 1)")
//                .padding()
//            Spacer()
//            Image(screening.timeLimitImage)
//                .resizable()
//                .scaledToFit()
//                .frame(width: 100, height: 100)
//            Image(screening.ageImage)
//                .resizable()
//                .scaledToFit()
//                .frame(width: 100, height: 100)
//        }
//        .onTapGesture {
//            if !selection.contains(screening) {
//                selection.insert(screening)
//            } else {
//                selection.remove(screening)
//            }
//        }
//    }
//    .isDetailLink(false)
//}
//.onDelete(perform: delete)

//                    NavigationLink(destination: ProfilePage(ageLimitImage: screening.ageImage, timeLimitImage: screening.timeLimitImage, show: self.$showProfile, screeningAdded: true)) {
//                        VStack(alignment: .leading) {
//                            Text("First Name: " + screening.firstName)
//                            Text("Last Name: " + screening.lastName)
//                            Text("Date of Birth: " + dateFormatter.string(from: screening.dateOfBirth))
//                            Text("Screening Date: " + dateFormatter.string(from: screening.screeningDate))
//                            Text("Student Age: \(screening.age)")
//                        }
//                        .padding()
//                    }
//                    .isDetailLink(false)
