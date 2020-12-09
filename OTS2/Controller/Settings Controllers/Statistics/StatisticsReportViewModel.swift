//
//  StatisticsReportViewModel.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/19/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation
import CoreData
import SwiftUI
import Combine

 class StatisticsReportViewModel: ObservableObject {
    
    var fetchRequest: FetchRequest<ScreeningData>
    var dataItems: FetchedResults<ScreeningData> { fetchRequest.wrappedValue }
    
    init() {
        
        fetchRequest = FetchRequest(entity: ScreeningData.entity(), sortDescriptors: [NSSortDescriptor(keyPath: \ScreeningData.screening_date, ascending: true)])
        
        
        UserDefaults.standard.register(defaults: [
            
            "userDefault.standard.selectedSpan": 0,
            "userDefault.standard.search_all_time_period": true,
            "userDefault.standard.beginPeriod": Date(),
            "userDefault.standard.endPeriod": Date(),
            "userDefault.standard.includeDays": [String](),
            
            "userDefault.standard.all_name": true,
            "userDefault.standard.names": [String](),
            "userDefault.standard.search_all_clinicians_names": true,
            "userDefault.standard.clinician_names" : [String](),
            "userDefault.standard.search_all_teacher_names": true,
            "userDefault.standard.teacher_names": [String](),
            "userDefault.standard.search_all_locations": true,
            "userDefault.standard.locations": [String](),
            "userDefault.standard.search_all_grades": true,
            "userDefault.standard.grades": [String](),
            "userDefault.standard.include_receptive_expressive_language": true,
            "userDefault.standard.include_grammatical_question": true,
            "userDefault.standard.include_articulation": true,
            "userDefault.standard.search_all_native_language": true,
            "userDefault.standard.native_languages": [String](),
            "userDefault.standard.search_all_ethnicities": true,
            "userDefault.standard.ethnicities": [String](),
            "userDefault.standard.include_male": true,
            "userDefault.standard.include_female": true,
            "userDefault.standard.include_other": true
//            "userDefault.standard.graph_selected": [String]()
        ])
        
        
        
   
    }
    
    @Published var span = Span.all
    
    @Published var selectedSpan: Int = UserDefaults.standard.integer(forKey: "userDefault.standard.selectedSpan") {
        didSet {
            UserDefaults.standard.set(selectedSpan, forKey: "userDefault.standard.selectedSpan")
        }
    }
    
    @Published var search_all_time_period: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.search_all_time_period") {
        didSet {
            UserDefaults.standard.set(search_all_time_period, forKey: "userDefault.standard.search_all_time_period")
        }
    }
    @Published var begin_time_period: Date = UserDefaults.standard.value(forKey: "userDefault.standard.beginPeriod") as? Date ?? Date() {
        didSet {
            UserDefaults.standard.set(begin_time_period, forKey: "userDefault.standard.beginPeriod") 
        }
    }
    @Published var end_time_period: Date = UserDefaults.standard.value(forKey: "userDefault.standard.endPeriod") as? Date ?? Date() {
        didSet {
            UserDefaults.standard.set(end_time_period, forKey: "userDefault.standard.endPeriod")
        }
    }
    
    @Published var include_days: [String] = UserDefaults.standard.stringArray(forKey: "userDefault.standard.includeDays") ?? [String]()  {
        didSet {
            UserDefaults.standard.set(include_days, forKey: "userDefault.standard.includeDays")
        }
    }
    
    @Published var weekDayNames: [String] = ["Mon", "Tue", "Wed", "Th", "Fri", "Sat", "Sun"]
    
    @Published var search_all_name: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.all_name") {
        didSet {
            UserDefaults.standard.set(search_all_name, forKey: "userDefault.standard.all_name")
        }
    }
    
    @Published var names: [String] = UserDefaults.standard.array(forKey: "userDefault.standard.names") as? [String] ?? [String]() {
        didSet {
            UserDefaults.standard.set(names, forKey: "userDefault.standard.names")
        }
    }
    
    @Published var search_all_clinicians_names: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.search_all_clinicians_names") {
        didSet {
            UserDefaults.standard.set(search_all_clinicians_names, forKey: "userDefault.standard.search_all_clinicians_names")
        }
    }
    
    @Published var clinician_names: [String] = UserDefaults.standard.array(forKey:  "userDefault.standard.clinician_names") as? [String] ?? [String]() {
        didSet {
            UserDefaults.standard.set(clinician_names, forKey:  "userDefault.standard.clinician_names")
        }
    }
    
    @Published var search_all_teacher_names: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.search_all_teacher_names") {
        didSet {
            UserDefaults.standard.set(search_all_teacher_names, forKey: "userDefault.standard.search_all_teacher_names")
        }
    }
    
    @Published var teacher_names: [String] = UserDefaults.standard.array(forKey:  "userDefault.standard.teacher_names") as? [String] ?? [String]() {
        didSet {
            UserDefaults.standard.set(teacher_names, forKey:  "userDefault.standard.teacher_names")
        }
    }
    
    @Published var search_all_locations: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.search_all_locations") {
        didSet {
            UserDefaults.standard.set(search_all_locations, forKey: "userDefault.standard.search_all_locations")
        }
    }
    @Published var locations: [String] = UserDefaults.standard.array(forKey: "userDefault.standard.locations") as? [String] ?? [String]() {
        didSet {
            UserDefaults.standard.set(locations, forKey: "userDefault.standard.locations")
        }
    }
    
    @Published var search_all_date_of_birth = true
    @Published var begin_of_birth_date = Date()
    @Published var end_of_birth_date = Date()
    
    @Published var search_all_grades: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.search_all_grades") {
        didSet {
            UserDefaults.standard.set(search_all_grades, forKey: "userDefault.standard.search_all_grades")
        }
    }
    
    @Published var grades: [String] = UserDefaults.standard.array(forKey:  "userDefault.standard.grades") as? [String] ?? [String]() {
        didSet {
            UserDefaults.standard.set(grades, forKey:  "userDefault.standard.grades")
        }
    }
    
    @Published var include_receptive_expressive_language: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.include_receptive_expressive_language") {
        didSet {
            UserDefaults.standard.set(include_receptive_expressive_language, forKey: "userDefault.standard.include_receptive_expressive_language")
        }
    }
    @Published var include_grammatical_question: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.include_grammatical_question") {
        didSet {
            UserDefaults.standard.set(include_grammatical_question, forKey: "userDefault.standard.include_grammatical_question")
        }
    }
    @Published var include_articulation: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.include_articulation") {
        didSet {
            UserDefaults.standard.set(include_articulation, forKey: "userDefault.standard.include_articulation")
        }
    }
    
    @Published var search_all_native_language: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.search_all_native_language") {
        didSet {
            UserDefaults.standard.set(search_all_native_language, forKey: "userDefault.standard.search_all_native_language")
        }
    }
    
    @Published var native_languages: [String] = UserDefaults.standard.array(forKey: "userDefault.standard.native_languages") as? [String] ?? [String]() {
        didSet {
            UserDefaults.standard.set(native_languages, forKey: "userDefault.standard.native_languages")
        }
    }
    
    @Published var search_all_ethnicities: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.search_all_ethnicities") {
        didSet {
            UserDefaults.standard.set(search_all_ethnicities, forKey: "userDefault.standard.search_all_ethnicities")
        }
    }
    @Published var ethnicities: [String] = UserDefaults.standard.array(forKey: "userDefault.standard.ethnicities") as? [String] ?? [String]() {
        didSet {
            UserDefaults.standard.set(ethnicities, forKey: "userDefault.standard.ethnicities")
        }
    }
    
    @Published var include_male: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.include_male") {
        didSet {
            UserDefaults.standard.set(include_male, forKey: "userDefault.standard.include_male")
        }
    }
    @Published var include_female: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.include_female") {
        didSet {
            UserDefaults.standard.set(include_female, forKey: "userDefault.standard.include_female")
        }
    }
    
    @Published var include_other: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.include_other") {
        didSet {
            UserDefaults.standard.set(include_other, forKey: "userDefault.standard.include_other")
        }
    }
    
    @Published var graphList = [Bool](repeating: false, count: GraphList.allCases.count)
   
    
  

    
//    private func fetchFromCoreData() -> [ScreeningData]? {
//
//        let appDel = UIApplication.shared.delegate as! AppDelegate
//        let context = appDel.persistentContainer.viewContext
//        let screeingRequest = NSFetchRequest<NSFetchRequestResult>.init(entityName: "ScreeningData")
//        screeingRequest.returnsObjectsAsFaults = false
//        let entityDescription = NSEntityDescription.entity(forEntityName: "ScreeningData", in: context)
//        let fetchRequest = NSFetchRequest<NSFetchRequestResult>()
//        fetchRequest.entity = entityDescription
//
//        var predicates = [NSPredicate]()
//        var p = NSPredicate(value: true)
//
//        @NSManaged public var accuracy_for_category: Dictionary<Int, Double>
//        @NSManaged public var articulation_question_excluded: NSNumber
//        @NSManaged public var articulation_question_only: NSNumber
//        @NSManaged public var comprehension: NSNumber
//        @NSManaged public var elapsed_time: NSNumber
//        @NSManaged public var elapsed_time_dic: Dictionary<String, Int>
////        @NSManaged public var enthnicity: String
//        @NSManaged public var family_name: String
//        @NSManaged public var gender: String
//        @NSManaged public var grammatical_question_excluded: NSNumber
//        @NSManaged public var hearing_result: String
//        @NSManaged public var hearing_test_date: Date
//        @NSManaged public var id: String
//        @NSManaged public var intelligibility: NSNumber
//        @NSManaged public var last_read_question_id: NSNumber
//        @NSManaged public var num_of_prompt_shown: Dictionary<Int, Int>
////        @NSManaged public var problem_solving: NSNumber
//        @NSManaged public var removed_categories_id: Set<Int>
//        @NSManaged public var student_name: String
//        @NSManaged public var target_age: NSNumber
//        @NSManaged public var time_limit: NSNumber
////        @NSManaged public var vision_result: String
//        @NSManaged public var vision_test_date: Date
//        @NSManaged public var answers: NSSet


//        p = predicateDate(attribute: "screening_date", criterion: search_all_time_period, from: begin_time_period, to: end_time_period)
//        predicates.append(p)
//
//        p = predicateStudentName()
//        predicates.append(p)
//
//        p = stringPredicate(attribute: "specialist_name", criterion: search_all_clinicians_names, strings: clinician_names)
//        predicates.append(p)
//
//        p = stringPredicate(attribute: "teachers_name", criterion: search_all_teacher_names, strings: teacher_names)
//        predicates.append(p)
//
//        p = stringPredicate(attribute: "room", criterion: search_all_locations, strings: locations)
//        predicates.append(p)
//
//        p = predicateDate(attribute: "date_of_birth", criterion: search_all_date_of_birth, from: begin_of_birth_date, to: end_of_birth_date)
////        predicates.append(p)
//
//        p = stringPredicate(attribute: "grade", criterion: search_all_grades, strings: grades)
//        predicates.append(p)
//
//        p = stringPredicate(attribute: "native_language", criterion: search_all_native_language, strings: native_languages)
//        predicates.append(p)
//
//        p = stringPredicate(attribute: "enthnicity", criterion: search_all_ethnicities, strings: ethnicities)
//        predicates.append(p)
//
//        let players = try! context.fetch(fetchRequest) as! [ScreeningData]
//        let gender_filtered = genderFilter(data: players)
//
//        return dayOfTheDayFilter(data: gender_filtered)
//    }
    
    private func predicateDate(attribute: String, criterion: Bool, from: Date, to: Date) -> NSPredicate {
        
        if search_all_time_period == false {
            let beginDate = NSPredicate(format: "\(attribute) >= %@", from as CVarArg)
            let endDate = NSPredicate(format: "\(attribute) <= %@", to as CVarArg)
            return NSCompoundPredicate(orPredicateWithSubpredicates: [beginDate, endDate])
        }
        
        return NSPredicate(value: true)
    }
    
    private func predicateStudentName() -> NSPredicate {
        
        if search_all_name == false {
            var namePredicates = [NSPredicate]()
            for each in names {
                let x = NSPredicate(format: "student_name = %@ OR student_name = nil", each)
                let y = NSPredicate(format: "family_name = %@ OR family_name = nil", each)
                let z = NSCompoundPredicate(andPredicateWithSubpredicates: [x, y])
                namePredicates.append(z)
            }
        }
        return NSPredicate(value: true)
    }
    
    private func stringPredicate(attribute: String, criterion: Bool, strings: [String]) -> NSPredicate {
        if criterion == false {
            var orPredicate = [NSPredicate]()
            for string in strings {
                let x = NSPredicate(format: "\(attribute) = %@ OR \(attribute) = nil", string)
                orPredicate.append(x)
            }
            
            return NSCompoundPredicate(orPredicateWithSubpredicates: orPredicate)
        }
        
        return NSPredicate(value: true)
    }
    
    private func genderFilter(data: [ScreeningData]) -> [ScreeningData] {
        
        let x = data.compactMap { (value: ScreeningData) -> ScreeningData? in
            
            if value.gender == "Male" && include_male == true {
                return value
            }
            
            if value.gender == "Female" && include_female == true {
                return value
            }

            if value.gender == "Other" && include_other == true {
                return value
            }
            
            return nil
        }
        
        return x
    }
    
//    private func dayOfTheDayFilter(data: [ScreeningData]) -> [ScreeningData] {
//
//        var filteredDate = [ScreeningData]()
//
//        for each in data {
//
//            let date = each.screening_date.weekday
//            let weekDay = weekDayNames[date]
//            if include_days.contains(weekDay) {
//                filteredDate.append(each)
//
//            }
//
//        }
//        return filteredDate
//    }
//
    private func checkTimePeriod(data: [ScreeningData]) -> [ScreeningData] {
        
        if search_all_time_period == false {
            var filteredData = [ScreeningData]()
            for each in data {
                if begin_time_period <= each.screening_date && each.screening_date <= end_time_period {
                    filteredData.append(each)
                    
                }
            }
            return filteredData
        }
        return data
    }
}

 



