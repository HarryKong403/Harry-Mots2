//
//  StatisticsContentView.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/17/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import SwiftUI
import Combine

struct StatisticsContentView: View {
    
    @State private var receptiveState = false
    @State private var grammaticalState = false
    @State private var articulationState = false
    @State private var pickerTag: Int = 0
    @State private var timePeriodState = true
    @State private var weekDaysState = [false, false, false, false, false, false, false]
    
    var body: some View {
            Form {
                
                // Categories
                Section(header: Text("INCLUDE CATEGORIES")) {
                    VStack(alignment: .leading) {
                       Categories(category: "Receptive & Expressive Language", status: $receptiveState)
                        Divider()
                            .frame(height: 1)
                            .foregroundColor(.secondary)
                        Categories(category: "Grammatical Questions", status: $grammaticalState)
                        Divider()
                            .frame(height: 1)
                            .foregroundColor(.secondary)
                        Categories(category: "Articulation Questions", status: $articulationState)
                    }
                }
                
                // Span
                Section(header: Text("SPAN")) {
                    
                    Picker(selection: $pickerTag, label: Text("span")) {
                        Text("Daily").tag(0)
                        Text("Weekly").tag(1)
                        Text("Monthly").tag(2)
                        Text("Quarterly").tag(3)
                        Text("Anual").tag(4)
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
                
                // Time period
                Section(header: Text("EXCLUDE DAYS")) {
                    Toggle(isOn: $timePeriodState) {
                        Text("Search all time period")
                    }
                }
                
                // WeekDays
                Section(header: Text("EXCLUDE DAYS")) {
                    HStack(alignment: .center) {
                        HStack {
                            ForEach(WeekDaysPicker.allCases, id: \.self) { day in
                                ExcludeDays(state: $weekDaysState[day.rawValue], title: day.text)
                            }
                        }
                    }
                }
            }
    }
}

struct StatisticsContentView_Previews: PreviewProvider {
    static var previews: some View {
        StatisticsContentView()
    }
}

struct Categories: View {
    
    var category: String
    @Binding var status: Bool
    
    var body: some View {
        HStack {
            Image(systemName: status ? "square" : "checkmark.square")
                .font(.title)
                .foregroundColor(.orange)
                .onTapGesture {
                    self.status.toggle()
                }
            
            Text(category)
        }
    }
    
}

struct ExcludeDays: View {
    
    @Binding var state: Bool
    var title: String
    
    var body: some View {
        
        HStack {
            Image("checkmark")
                .foregroundColor(state ? Color(.systemBlue) : Color(.systemGray6))
            Text(title)
        }
        .onTapGesture {
            self.state.toggle()
        }
        Spacer()
    }
}

enum WeekDaysPicker: Int, CaseIterable {
    case sun, mon, tue, wed, th, fri, sat
    
    init(type: Int) {
        switch type {
        case 0: self = .sun
        case 1: self = .mon
        case 2: self = .tue
        case 3: self = .wed
        case 4: self = .th
        case 5: self = .fri
        case 6: self = .sat
        default:
            self = .sun
        }
    }
    
    var text: String {
        switch self {
        case .sun: return "Sun"
        case .mon: return "Mon"
        case .tue: return "Tue"
        case .wed: return "Wed"
        case .th: return "Th"
        case .fri: return "Fri"
        case .sat: return "Sat"
        }
    }
}
