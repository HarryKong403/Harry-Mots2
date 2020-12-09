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
    @State private var allNameStateList = [String]()
    @State private var clinicianNameState = true
    @State private var clinicianNameStateList = [String]()
    @State private var teacherNameState = true
    @State private var teachersNameList = [String]()
    @State private var locationState = true
    @State private var nameLocationsState = [String]()
    @State private var ageRangeState = true
    @State private var allAgeRangeState = [String]()
    @State private var gradeState = true
    @State private var allGradeState = [String]()
    @State private var toggleState = true
    @State private var nativeLanguageState = [String]()
    @State private var ethnicityState = true
    @State private var ethnicityListState = [String]()
    @State private var maleState = false
    @State private var femaleState = false
    @State private var otherGenderState = false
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
                        Picker(selection: $allNameStateList.onChange { selected in
                            self.statisticsVM.names = selected
                        }, label: Text("Student Name")) {
                            ForEach(0 ..< allNameStateList.count, id: \.self) { index in
                                Text(allNameStateList[index])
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
                        Picker(selection: $clinicianNameStateList.onChange { selected in
                            self.statisticsVM.clinician_names = selected
                            
                        }, label: Text("Clinician's Name")) {
                            ForEach(0 ..< clinicianNameStateList.count, id: \.self) { index  in
                                Text(clinicianNameStateList[index])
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
                        Picker(selection: $teachersNameList.onChange { selected in
                            self.statisticsVM.teacher_names = selected

                        }, label: Text("Teacher's Name")) {
                            ForEach(0 ..< teachersNameList.count, id: \.self) { index  in
                                Text(teachersNameList[index])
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
                        Picker(selection: $nameLocationsState.onChange { selected in
                            self.statisticsVM.locations = selected
                        }, label: Text("Location's Name")) {
                            ForEach(0 ..< nameLocationsState.count, id: \.self) { index  in
                                Text(nameLocationsState[index])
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
                        Picker(selection: $allGradeState.onChange { selected in
                            self.statisticsVM.grades = selected
                        }, label: Text("List of Grades")) {
                            ForEach(0 ..< allGradeState.count, id: \.self) { index  in
                                Text(allGradeState[index])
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
                        Picker(selection: $nativeLanguageState.onChange { selected in
                            self.statisticsVM.native_languages = selected
                        }, label: Text("List of Languages")) {
                            ForEach(0 ..< nativeLanguageState.count, id: \.self) { index  in
                                Text(nativeLanguageState[index])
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
                        Picker(selection: $ethnicityListState.onChange { selected in
                            self.statisticsVM.ethnicities = selected
                        }, label: Text("Ethnicity's List")) {
                            ForEach(0 ..< ethnicityListState.count, id: \.self) { index  in
                                Text(ethnicityListState[index])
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

