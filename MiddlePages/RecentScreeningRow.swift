//
//  RecentScreeningRow.swift
//  MiddlePages
//
//  Created by Luke Wangsness on 10/18/21.
//

import SwiftUI

struct RecentScreeningRow: View {
    
    static func == (lhs: RecentScreeningRow, rhs: RecentScreeningRow) -> Bool {
        lhs.screening == rhs.screening
    }
    
    @State var showProfile = false
    var screening: Screening
    
    @EnvironmentObject var recentScreenings: RecentScreenings
    
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.dateFormat = "MM dd, yyyy"
        return formatter
    }()
    
    var body: some View {
        NavigationLink(destination: ProfilePage(ageLimitImage: screening.info.ageImage, timeLimitImage: screening.info.timeLimitImage, show: self.$showProfile, screeningAdded: true), isActive: self.$showProfile) {
            HStack {
                VStack(alignment: .leading) {
                    Text("First Name: " + screening.info.childFirstName)
                    Text("Last Name: " + screening.info.childlastName)
                    Text("Date of Birth: " + dateFormatter.string(from: screening.info.Birthdate))
                    Text("Screening Date: " + dateFormatter.string(from: screening.info.Screendate))
                    Text("Student Age: \(screening.info.ageInterval)")
                    // this is a test
                }
                    .padding()
                Text("Score: 75%")
                    .padding()
                Text("Number of tests: \((screening.sameChildScreenings?.count ?? 0) + 1)")
                    .padding()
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
//            .onTapGesture {
//                recentScreenings.screeningSelected = screening
//            }
        }
        .isDetailLink(false)
    }
}

struct CheckMark: View {
    var screening: Screening
    var selection: Set<Screening>
    
    var body: some View {
        Image(systemName: selection.containsScreening(screening) ? "checkmark.circle" : "circle")
            .font(.title)
            .foregroundColor(.blue)
    }
}

struct ChildInfo: View {
    var screening: Screening
    @EnvironmentObject var recentScreenings: RecentScreenings
    
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.dateFormat = "MM/dd, yyyy"
        return formatter
    }()
    
    var body: some View {
        VStack(alignment: .leading) {
            if screening.isParent {
                Text("First Name: " + screening.info.childFirstName)
                Text("Last Name: " + screening.info.childlastName)
                Text("Student Age: \(screening.info.ageInterval)")
                Text("Date of Birth: " + dateFormatter.string(from: screening.info.Birthdate))
            }
            Text("Screening Date: " + dateFormatter.string(from: screening.info.Screendate))
        }
        .padding()
    }
    
}

//struct RecentScreeningRow_Previews: PreviewProvider {
//    static var previews: some View {
//        RecentScreeningRow()
//    }
//}
