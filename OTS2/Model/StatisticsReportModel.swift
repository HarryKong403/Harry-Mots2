//
//  StatisticsReportModel.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/20/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation
import CoreData
import UIKit


class StatisticsReportModel {
    
    var span = "Day"
    
    var search_all_time_period = true
    var begin_time_period = Date()
    var end_time_period = Date()
    
    var include_days = Set<WeekDay>()
    
    var search_all_name = true
    var names = [(firstname: String, lastname: String)]()
    
    var search_all_clinicians_names = true
    var clinician_names = [String]()
    
    var search_all_teacher_names = true
    var teacher_names = [String]()
    
    var search_all_locations = true
    var locations = [String]()
    
    var search_all_date_of_birth = true
    var begin_of_birth_date = Date()
    var end_of_birth_date = Date()
    
    var search_all_grades = true
    var grades = [String]()
    
    var include_receptive_expressive_language = true
    var include_grammatical_question = true
    var include_articulation = true
    
    var search_all_native_language = true
    var native_languages = [String]()
    
    var search_all_ethnicities = true
    var ethnicities = [String]()
    
    var include_male = true
    var include_female = true
    var include_other = true
    
    var graph_generation = Dictionary<Int, Bool>()
    
    var data: [ScreeningData]? = nil
    
    func getData() -> [ScreeningData] {
        if let data = data {
            return data
        } else {
            return fetchFromCoreData()!
        }
    }
    
    private func fetchFromCoreData() -> [ScreeningData]? {
        return nil
        
//        let appDel = UIApplication.shared.delegate as! AppDelegate
//        let context = appDel.managedObjectContext
//        let screeingRequest = NSFetchRequest<NSFetchRequestResult>.init(entityName: "ScreeningData")
//        screeingRequest.returnsObjectsAsFaults = false
//        let entityDescription = NSEntityDescription.entity(forEntityName: "ScreeningData", in: context)
//        let fetchRequest = NSFetchRequest<NSFetchRequestResult>()
//        fetchRequest.entity = entityDescription
//
//        var predicates = [NSPredicate]()
//        var p = NSPredicate(value: true)
//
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
//        predicates.append(p)
//
//        p = stringPredicate(attribute: "grade", criterion: search_all_grades, strings: grades)
//        predicates.append(p)
//
//        p = stringPredicate(attribute: "native_language", criterion: search_all_native_language, strings: native_languages)
//        predicates.append(p)
//
//        p = stringPredicate(attribute: "ethnicity", criterion: search_all_ethnicities, strings: ethnicities)
//        predicates.append(p)
//
//        let players = try! context.fetch(fetchRequest) as! [ScreeningData]
//        let gender_filtered = genderFilter(data: players)
//
//        return dayOfTheDayFilter(data: gender_filtered)
    }
    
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
                let x = NSPredicate(format: "student_name = %@ OR student_name = nil", each.firstname)
                let y = NSPredicate(format: "family_name = %@ OR family_name = nil", each.lastname)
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
    
    private func dayOfTheDayFilter(data: [ScreeningData]) -> [ScreeningData] {
        
        var filteredDate = [ScreeningData]()
        
        for each in data {
            
            guard let date = each.screening_date?.weekday else { return []}
            if let weekDay = WeekDay(rawValue: date) {
                if include_days.contains(weekDay) {
                    filteredDate.append(each)
                }
            }
        }
        return filteredDate
    }
    
    private func checkTimePeriod(data: [ScreeningData]) -> [ScreeningData] {
        
        if search_all_time_period == false {
            var filteredData = [ScreeningData]()
            for each in data {
                if begin_time_period <= each.screening_date! && each.screening_date! <= end_time_period {
                    filteredData.append(each)
                    
                }
            }
            return filteredData
        }
        return data
    }
}
