//
//  StatisticsContentView.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/17/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//
import Foundation
import SwiftUI
import Combine
import CoreData

struct StatisticsContentView: View {
    
    @Environment(\.managedObjectContext) var context
    
    var fetchRequest: FetchRequest<ScreeningData>
    var dataItems: FetchedResults<ScreeningData> { fetchRequest.wrappedValue }
    @EnvironmentObject var statisticsVM: StatisticsReportViewModel
    
    init() {
        fetchRequest = FetchRequest(
            entity: ScreeningData.entity(),
            sortDescriptors: [NSSortDescriptor(keyPath: \ScreeningData.screening_date, ascending: true)
            ])
       
    }
    
    @State var span = Span.all
    @State var selectedSpan = 0
    
    @State private var receptiveState = true
    @State private var grammaticalState = true
    @State private var articulationState = true
    @State private var timePeriodState = true
    @State private var startDateState = Date()
    @State private var endDateState = Date()
    
    @State private var weekDaysName: [String] = ["Mon", "Tue", "Wed", "Th", "Fri", "Sat", "Sun"]
    @State private var selectionDays: [String] = []
    
    @State private var allNamesState = true
    @State private var clinicianNameState = true
    @State private var teacherNameState = true
    @State private var locationState = true
    @State private var ageRangeState = true
    @State private var allAgeRangeState = [String]()
    @State private var gradeState = true
    @State private var toggleState = true
    @State private var ethnicityState = true
    @State private var maleState = true
    @State private var femaleState = true
    @State private var otherGenderState = true
    @State private var studentNameState = ""
    @State var graphList = [Bool](repeating: false, count: GraphList.allCases.count)
   
    var body: some View {
      
        Form {
                // Categories
                Section(header: Text("INCLUDE CATEGORIES")) {
                    VStack(alignment: .leading) {
                        CategoriesView(category: "Receptive & Expressive Language", status: $receptiveState.onChange { selected in
                            let item = ScreeningData(context: context)
                            item.articulation_question_only = selected
                            try? context.save()
                            self.statisticsVM.include_receptive_expressive_language = selected
                        })
                        Divider()
                            .frame(height: 1)
                            .foregroundColor(.secondary)
                        CategoriesView(category: "Grammatical Questions", status: $grammaticalState.onChange { selected in
                            let item = ScreeningData(context: context)
                            item.grammatical_question_excluded = selected
                            try? context.save()
                            self.statisticsVM.include_grammatical_question = selected
                        })
                        Divider()
                            .frame(height: 1)
                            .foregroundColor(.secondary)
                        CategoriesView(category: "Articulation Questions", status: $articulationState.onChange { selected in
                            self.statisticsVM.include_articulation = selected
                            let item = ScreeningData(context: context)
                            item.articulation_question_excluded = selected
                            try? context.save()
                        })
                    }
                }
              // ******************************************** //
                // Span
                Section(header: Text("SPAN")) {
                    Picker("span", selection: $selectedSpan.onChange { selected in
                        self.statisticsVM.selectedSpan = selected
                    }) {
                        ForEach(0 ..< span.count) {
                            Text(self.span[$0])
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
            
            // Time period
            Section(header: Text("EXCLUDE DAYS")) {
                
                VStack {
                    Toggle(isOn: $timePeriodState.onChange { selected in
                        self.statisticsVM.search_all_time_period = selected
                        
                    }) {
                        Text("Search all time period")
                    }
              
                    
                    if !timePeriodState {
                        
                        DatePicker("Earliest Screening Data", selection: $startDateState.onChange { selected in
                            self.statisticsVM.begin_time_period = selected
                            
                        })
                        DatePicker("Latest Screening Data", selection: $endDateState.onChange { selected in
                            self.statisticsVM.end_time_period = selected
                        })
                        
                    }
                    
                    
                }
            }
            
        
            // ********************************************************** //
            // WeekDays
            Section(header: Text("EXCLUDE DAYS")) {
                List {
                    ForEach(self.weekDaysName, id: \.self) { item in
                        MultipleSelectionRowWeekDay(title: item, isSelected: self.selectionDays.contains(item)) {
                            if self.selectionDays.contains(item) {
                                self.selectionDays.removeAll(where: { $0 == item })
                            }
                            else {
                                self.selectionDays.append(item)
                                self.statisticsVM.include_days = self.selectionDays
                            }
                        }
                        
                    }
                }
                
            }
            
            
            Group {
                // All names
                Section(header: Text("Search all names")) {
                    Toggle(isOn: $allNamesState.onChange { selected in
                        self.statisticsVM.search_all_name = selected
                    }) {
                        Text("Search all names")
                    }
                    
                    if !allNamesState {
                        Picker("Student name", selection: $allNamesState.onChange { selected in
                            self.statisticsVM.search_all_name = selected
                        }) {
                            ForEach(dataItems) { todoItem in
                                StudentNames(todoItem: todoItem)
                            }
                        }
                    }
                }
                
                // Clinician's name
                Section(header: Text("CLINICIAN'S NAME")) {
                    Toggle(isOn: $clinicianNameState.onChange { selected in
                        self.statisticsVM.search_all_clinicians_names = selected
                    }) {
                        Text("Search all clinician names")
                    }
                    
                    if !clinicianNameState {
                        Picker("Clinician's Name", selection: $clinicianNameState.onChange({ (selected) in
                            self.statisticsVM.search_all_clinicians_names = selected
                        })) {
                            ForEach(dataItems) { dataItem in
                                SpecialistNames(todoItem: dataItem)
                            }
                        }
                    }
                }
                
                // Teacher's name
                Section(header: Text("TEACHER'S NAME")) {
                    Toggle(isOn: $teacherNameState.onChange { selected in
                        self.statisticsVM.search_all_teacher_names = selected
                    }) {
                        Text("Search all teacher's name")
                    }
                    
                    if !teacherNameState {
                        Picker("Teacher's name", selection: $teacherNameState.onChange({ (selected) in
                            self.statisticsVM.search_all_teacher_names = selected
                        })) {
                            ForEach(dataItems) { dataItem in
                                SpecialistNames(todoItem: dataItem)
                            }
                        }
                    }
                }
                
                // Locations
                Section(header: Text("locations".uppercased())) {
                    Toggle(isOn: $locationState.onChange { selected in
                        self.statisticsVM.search_all_locations = selected
                    }) {
                        Text("Search all locations")
                    }
                    
                    if !locationState {
                        Picker("Locations", selection: $locationState.onChange({ (selected) in
                            self.statisticsVM.search_all_locations = selected
                        })) {
                            ForEach(dataItems) { dataItem in
                                LocationNames(todoItem: dataItem)
                            }
                        }
                    }
                }
                
                // Ages
                Section(header: Text("Age range".uppercased())) {
                    Toggle(isOn: $ageRangeState) {
                        Text("Search all ages")
                    }
                    
                    if !ageRangeState {
                        Picker(selection: $allAgeRangeState, label: Text("List of Ages")) {
                            ForEach(0 ..< allAgeRangeState.count, id: \.self) { index  in
                                Text(allAgeRangeState[index])
                            }
                        }
                    }
                }
                
                // Grades
                Section(header: Text("grade".uppercased())) {
                    Toggle(isOn: $gradeState.onChange { selected in
                        self.statisticsVM.search_all_grades = selected
                    }) {
                        Text("Search all grades")
                    }
                    
                    if !gradeState {
                        Picker("Grades", selection: $gradeState.onChange({ (selected) in
                            self.statisticsVM.search_all_grades = selected
                        })) {
                            ForEach(dataItems) { dataItem in
                                GradesList(todoItem: dataItem)
                            }
                        }
                    }
                }
                
                // Languages
                Section(header: Text("native language".uppercased())) {
                    Toggle(isOn: $toggleState.onChange { selected in
                        self.statisticsVM.search_all_native_language = selected
                    }) {
                        Text("Search all languages")
                    }
                    
                    if !toggleState {
                        Picker("Native Language", selection: $toggleState.onChange({ (selected) in
                            self.statisticsVM.search_all_native_language = selected
                        })) {
                            ForEach(dataItems) { dataItem in
                                NativeLanguageList(todoItem: dataItem)
                            }
                        }

                    }
                }
                
                // Ethnicity
                Section(header: Text("ethnicity".uppercased())) {
                    Toggle(isOn: $ethnicityState.onChange { selected in
                        self.statisticsVM.search_all_ethnicities = selected
                    }) {
                        Text("Search all ethnicity")
                    }
                    
                    if !ethnicityState {
                        Picker("Ethnicity", selection: $ethnicityState.onChange({ (selected) in
                            self.statisticsVM.search_all_ethnicities = selected
                        })) {
                            ForEach(dataItems) { dataItem in
                                EthnicityList(todoItem: dataItem)
                            }
                        }

                    }
                }
                
                // Gender
                Section(header: Text("gender".uppercased())) {
                    VStack(alignment: .leading) {
                        CategoriesView(category: "Male", status: $maleState.onChange {
                            selected in
                            self.statisticsVM.include_male = selected
                        })
                        Divider()
                            .frame(height: 1)
                            .foregroundColor(.secondary)
                        CategoriesView(category: "Female", status: $femaleState.onChange { selected in
                            self.statisticsVM.include_female = selected
                        })
                        Divider()
                            .frame(height: 1)
                            .foregroundColor(.secondary)
                        CategoriesView(category: "Other", status: $otherGenderState.onChange { selected in
                            self.statisticsVM.include_other = selected
                        })
                    }
                }
                
                // Graph Generation
                Section(header: Text("graph generation".uppercased())) {
                    List {
                        ForEach(0 ..< graphList.count, id: \.self) { i in
                            Toggle(isOn: self.$graphList[i], label: {
                                Text( "\(i + 1): " + GraphList.allCases[i].rawValue)
                                    .font(.system(size: 12))
                            })
                            .toggleStyle(CheckmarkToggleStyle())
                        }
                    }
                    
                }
            }
        }
        }

    }



struct StatisticsContentView_Previews: PreviewProvider {
    static var previews: some View {
        StatisticsContentView().environmentObject(StatisticsReportViewModel()).environment(\.managedObjectContext, (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext)
    }
}


struct CategoriesView: View {
    
    var category: String
    @Binding var status: Bool
    
    var body: some View {
        HStack {
            Image(systemName: status ? "checkmark.square" : "square")
                .font(.title)
                .foregroundColor(.orange)
                .onTapGesture {
                    self.status.toggle()
                }
            
            Text(category)
        }
    }
    
}

enum Span: Int, CaseIterable, Identifiable {
    case Daily, Weekly, Monthly, Quarterly, Anually
    static var all: [String] = Span.allCases.map { $0.name }
}

extension Span {
    var id: UUID {
        return UUID()
    }
    var name: String {
        switch self {
        case .Daily: return "Daily"
        case .Weekly: return "Weekly"
        case .Monthly: return "Monthly"
        case .Quarterly: return "Quarterly"
        case .Anually: return "Anually"
        }
    }
}


struct MultipleSelectionRowWeekDay: View {
    
    var title: String
    var isSelected: Bool
    var action: () -> Void
    
    var body: some View {
        HStack {
            Text(self.title)
            Spacer()
            Button(action: self.action) {
                if self.isSelected {
                    Image(systemName: "checkmark")
                }
            }
            .padding()
        }
    }
}


enum GraphList: String, CaseIterable, Hashable {
    
    case nspl = "Number of Screenings per Location"
    case asl = "Average Scores per Location"
    case nsg = "Number of Screenings per Grade"
    case asc = "Average Scores by Category"
    case nca = "Number of Children per Age"
    case asa = "Average Scores by Age"
    case nsstp = "Number of Screenings per Selected Time Period"
    case actc = "Average Completion Time by Category"
    case acta = "Average Completion Time by Age"
    case aila = "Average Intelligibility Level by Age"
    case ailna = "Average Intelligibility Level by Native Language"
    case apslnl = "Average Problem Solving Level by Native Language"
    case aslnl = "Average Comprehension Level by Native Language"
    case aile = "Average Intelligibility Level by Ethnicity"
    case apsle = "Average Problem Solving Level by Ethnicity"
    case acle = "Average Comprehension Level by Ethnicity"
    case apslg = "Average Problem Solving Level by Gender"
    case aclg = "Average Comprehension Level by Gender"
    case apsla = "Average Problem Solving Level by Age"
    case acla = "Average Comprehension Level by Age"
    case ase = "Average Scores by Ethnicity"
    case asnl = "Average Scores by Native Language"
    case asg = "Average Scores by Gender"
    case ncnl = "Number of children by Native Language"
    case nce = "Number of children by Ethnicity"
    case ailg = "Average Intelligibility Level by Gender"
}

struct CheckmarkToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            Button(action: {
                withAnimation {
                    configuration.$isOn.wrappedValue.toggle()
                }
            }) {
                HStack {
                    configuration.label.foregroundColor(.primary)
                    Spacer()
                    if configuration.isOn {
                        Image(systemName: "checkmark").foregroundColor(.primary)
                    }
                }
            }
        }
    }
}



struct StudentNames: View {
    
    @Environment(\.managedObjectContext) var context
    
    @ObservedObject var todoItem: ScreeningData
    
    var body: some View {
        
        List {
            Text(todoItem.student_name + todoItem.family_name)
        }
        .onReceive(todoItem.objectWillChange) { (_) in
            if self.todoItem.hasChanges {
                try? context.save()
            }
        }

    }
}

struct SpecialistNames: View {
    
    @Environment(\.managedObjectContext) var context
    
    @ObservedObject var todoItem: ScreeningData
    
    var body: some View {
        
        List {
            Text(todoItem.specialist_name)
        }
        .onReceive(todoItem.objectWillChange) { (_) in
            if self.todoItem.hasChanges {
                try? context.save()
            }
        }

    }
}

struct TeachersNames: View {
    
    @Environment(\.managedObjectContext) var context
    
    @ObservedObject var todoItem: ScreeningData
    
    var body: some View {
        
        List {
            Text(todoItem.teachers_name)
        }
        .onReceive(todoItem.objectWillChange) { (_) in
            if self.todoItem.hasChanges {
                try? context.save()
            }
        }

    }
}

struct LocationNames: View {
    
    @Environment(\.managedObjectContext) var context
    
    @ObservedObject var todoItem: ScreeningData
    
    var body: some View {
        
        List {
            Text(todoItem.room)
        }
        .onReceive(todoItem.objectWillChange) { (_) in
            if self.todoItem.hasChanges {
                try? context.save()
            }
        }

    }
}

struct GradesList: View {
    
    @Environment(\.managedObjectContext) var context
    
    @ObservedObject var todoItem: ScreeningData
    
    var body: some View {
        
        List {
            Text(todoItem.grade)
        }
        .onReceive(todoItem.objectWillChange) { (_) in
            if self.todoItem.hasChanges {
                try? context.save()
            }
        }

    }
}

struct EthnicityList: View {
    
    @Environment(\.managedObjectContext) var context
    
    @ObservedObject var todoItem: ScreeningData
    
    var body: some View {
        
        List {
            Text(todoItem.ethnicity)
        }
        .onReceive(todoItem.objectWillChange) { (_) in
            if self.todoItem.hasChanges {
                try? context.save()
            }
        }

    }
}

struct NativeLanguageList: View {
    
    @Environment(\.managedObjectContext) var context
    
    @ObservedObject var todoItem: ScreeningData
    
    var body: some View {
        
        List {
            Text(todoItem.native_language)
        }
        .onReceive(todoItem.objectWillChange) { (_) in
            if self.todoItem.hasChanges {
                try? context.save()
            }
        }

    }
}
