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
            "userDefault.standard.search_all_clinicians_names": true,
            "userDefault.standard.search_all_teacher_names": true,
            "userDefault.standard.search_all_locations": true,
            "userDefault.standard.search_all_grades": true,
            "userDefault.standard.include_receptive_expressive_language": true,
            "userDefault.standard.include_grammatical_question": true,
            "userDefault.standard.include_articulation": true,
            "userDefault.standard.search_all_native_language": true,
            "userDefault.standard.native_languages": [String](),
            "userDefault.standard.search_all_ethnicities": true,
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
    
    
    @Published var search_all_clinicians_names: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.search_all_clinicians_names") {
        didSet {
            UserDefaults.standard.set(search_all_clinicians_names, forKey: "userDefault.standard.search_all_clinicians_names")
        }
    }
    
    @Published var search_all_teacher_names: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.search_all_teacher_names") {
        didSet {
            UserDefaults.standard.set(search_all_teacher_names, forKey: "userDefault.standard.search_all_teacher_names")
        }
    }
    
    
    @Published var search_all_locations: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.search_all_locations") {
        didSet {
            UserDefaults.standard.set(search_all_locations, forKey: "userDefault.standard.search_all_locations")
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
    
    
    @Published var search_all_ethnicities: Bool = UserDefaults.standard.bool(forKey: "userDefault.standard.search_all_ethnicities") {
        didSet {
            UserDefaults.standard.set(search_all_ethnicities, forKey: "userDefault.standard.search_all_ethnicities")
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
   
    
    func getAllNameStudent() -> [String] {
        
        var full_name = [String]()
        
        dataItems.filter { $0.student_name.isEmpty && !$0.family_name.isEmpty }.forEach {
            let name = $0.family_name
            full_name.append(name)
        }
        dataItems.filter { !$0.student_name.isEmpty && $0.family_name.isEmpty }.forEach {
            let name = $0.student_name
            full_name.append(name)
        }
        
        dataItems.filter { !$0.student_name.isEmpty && !$0.family_name.isEmpty }.forEach {
            let name = "\($0.student_name) \($0.family_name)"
            full_name.append(name)
        }
        
        return full_name
    }

    func getSpecialistNames() -> [String] {
        var names = [String]()
        dataItems.forEach {
            let name = $0.specialist_name
            names.append(name)
        }
        return names
    }
    
    func getTeacherNames() -> [String] {
        var names = [String]()
        dataItems.forEach {
            let name = $0.teachers_name
            names.append(name)
        }
        return names
    }
    
    func getLocationNames() -> [String] {
        var names = [String]()
        dataItems.forEach {
            let name = $0.room
            names.append(name)
        }
        return names
    }
    
    func getGradesList() -> [String] {
        var names = [String]()
        dataItems.forEach {
            let name = $0.grade
            names.append(name)
        }
        return names
    }
    
    func getEthnicitiesList() -> [String] {
        var names = [String]()
        dataItems.forEach {
            let name = $0.ethnicity
            names.append(name)
        }
        return names
    }
    
    func getNativeLanguageList() -> [String] {
        var names = [String]()
        dataItems.forEach {
            let name = $0.native_language
            names.append(name)
        }
        return names
    }
 }
