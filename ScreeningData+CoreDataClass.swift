//
//  ScreeningData+CoreDataClass.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/15/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//
//

import UIKit
import CoreData


public class ScreeningData: NSManagedObject {
    
    func addAnswer(answer: Answer) {
        let items = self.mutableSetValue(forKey: "answers")
        items.add(answer)
    }
    
    func numberOfResponse(categoryID: Int) -> (accuracy: Double?, answered: Int, passed: Int, total: Int) {
        let question_ids = Database.instance.getQuestionIDs(forId: categoryID)

        var answered = 0
        var passed = 0
        let total = question_ids.count

        let answer_set = answers as! Set<Answer>
        guard answer_set.count != 0 else
        {
            return (nil, 0, 0, 0)
        }
        
        let answers_for_category = answer_set.filter{ question_ids.contains(Int(truncating: $0.id!)) }
        
        answers_for_category.forEach {
            switch($0.result) {
            case "Passed":
                answered += 1
                passed += 1
                
            case "Failed":
                answered += 1
                
            default:
                break
                
            }
        }

        var accuracy: Double? = nil

        if answered != 0 {
            accuracy = Double(passed) / Double(answered)
        }

        return (accuracy, answered, passed, total)
    }
    
    func accuracy(categoryID: Int) -> Double? {
        return numberOfResponse(categoryID: categoryID).accuracy
    }
    
    // Updated correct answer rate by category
    func updateAccuracyForCategory() {
        Database.instance.loadAllQuestions()
        let questions = Database.instance.rspQuestions + Database.instance.grammarticalQuestions + Database.instance.articulationQuestions
        var category_set = Set<Int>()
        
        questions.forEach{
            category_set.insert($0.category_id)
        }
        
        category_set.forEach {
            accuracy_for_category![$0] = accuracy(categoryID: $0)
        }
    }
    
    // Updated correct answer rate by category
    func updateAccuracyForCategoryIfNeeded()
    {
        Database.instance.loadAllQuestions()
        let questions = Database.instance.rspQuestions + Database.instance.grammarticalQuestions + Database.instance.articulationQuestions
        var category_set = Set<Int>()
        
        questions.forEach{
            category_set.insert($0.category_id)
        }

        // if it is true, it is not needed to update.
        var flag = true
        
        category_set.forEach{
            if accuracy_for_category![$0] == nil
            {
                flag = false
            }
        }
        
        if flag == false
        {
            updateAccuracyForCategory()
        }
    }


    //TODO: organize

    var calculatedAccuracy = Dictionary<Int, Double>()

    func accuracyForStatistics(rsp: Bool, grammartical: Bool, articulation: Bool) -> Double? {
        var key = 0
        if rsp == true {
            key += 1
        }

        if grammartical == true {
            key += 2
        }

        if articulation == true {
            key += 4
        }

        if calculatedAccuracy[key] != nil {
            return calculatedAccuracy[key]
        }

        let x = self.accuracyForStatisticsSub(rsp: rsp, grammartical: grammartical, articulation: articulation)
        
        calculatedAccuracy[key] = x

        return calculatedAccuracy[key]
    }



    private func accuracyForStatisticsSub(rsp: Bool, grammartical: Bool, articulation: Bool) -> Double? {
        
        Database.instance.loadAllQuestions()
        
        var questions = [Question]()
        if rsp == true {
            questions += Database.instance.rspQuestions
        }
        if grammartical == true {
            questions += Database.instance.grammarticalQuestions
        }
        if rsp == true {
            questions += Database.instance.articulationQuestions
        }
        
        var answered = 0
        var passed = 0

        // Question ID-only array
        let ids = questions.map{ $0.id }
        
        // Answers only for the target question
        let answer_array = Array(answers as! Set<Answer>)
        guard answer_array.count != 0 else
        {
            return nil
        }
        
        let aws = Array(answers as! Set<Answer>).filter{ ids.contains(Int(truncating: $0.id!)) }
        
        for answer in aws {
            if answer.result == "Passed" {
                answered += 1
                passed += 1
            }
            if answer.result == "Failed" {
                answered += 1
            }
        }
        
        var accuracy: Double? = nil
        
        if answered != 0 {
            accuracy = Double(passed) / Double(answered)
        }
        
        // If it is not calculated, it is nil, and if it is invalid, it cannot be rewritten, so it remains nil.
        return accuracy
    }



    // (year, month, day)

    func age() -> (year: Int, month: Int, day: Int) {
        let calendar = Calendar.current
        
        let fromDate = calendar.startOfDay(for: date_of_birth!)
        let toDate = calendar.startOfDay(for: screening_date!)
        let difference = calendar.dateComponents([.day, .month, .year], from: fromDate, to: toDate)
        let y = difference.year!
        let m = difference.month!
        let d = difference.day!
        
        return (y, m, d)
    }

    func age_string() -> String {
        var result = ""

        let student_age = age()

        let year = student_age.0
        let month = student_age.1 % 12

        if year == 0 && month == 0 {
            return "0 year old."
        }

        switch year {
        case 0:
            result += ""
        case 1:
            result += "\(year) year "
        default:
            result += "\(year) years "
        }

        switch month {
        case 0:
             result += "old."
        case 1:

            if year != 0 {
                result += "and "
            }

            result += "\(month) month old."
        default:
            result += "\(month) months old."
        }

        return result
    }




    func setAnswered(id: Int, judge: String) {
        if let answer = find_answer_by_question_id(id: id) {
            answer.result = judge
        }
    }

    func get_button_status(id: Int) -> [Int] {
        let answer = find_answer_by_question_id(id: id)
        return (answer?.button)!
    }

    func set_button_status(id: Int, value: [Int]) {
        let answer = find_answer_by_question_id(id: id)
        answer?.button = value
    }


    // QuestionID -> Answer?
    // If not found nil
    func find_answer_by_question_id(id: Int) -> Answer? {
        
        let answer_set = answers as! Set<Answer>
        let array = answer_set.filter{ Int(truncating: $0.id!) == id }
        let first_element = array.first
        
        if let answer = first_element
        {
            return answer
        }
        
        return nil
    }

    func getDuration() -> Int {
        var elapsed_time = 0

        for value in elapsed_time_dic!.values {
            elapsed_time += value
        }

        return elapsed_time
    }

    func ageYearString() -> String
    {
        let ageInt = age().year
        let ageString: String
        
        if ageInt == 1 {
            ageString = "\(ageInt) year old"
        } else {
            ageString = "\(ageInt) years old"
        }
        
        return ageString
    }
}

enum sortBy: String {
    case dates = "screening_date"
    case first_name = "student_name"
    case family_name = "family_name"
    case grade = "grade"
    case birthday = "date_of_birth"
}


class ScreeningDataManager {
    
    static let instance = ScreeningDataManager()
    let appDelegate = UIApplication.shared.delegate as! AppDelegate
    var fetchResultController: NSFetchedResultsController<ScreeningData>!
    var info: ScreeningData?
    
    func new() -> ScreeningData? {
        
        let screeningData = ScreeningData(context: appDelegate.persistentContainer.viewContext)
        
        let uuid = CFUUIDCreate(nil)
        screeningData.id = CFUUIDCreateString(nil, uuid) as String
        screeningData.screening_date = Date()
        screeningData.date_of_birth = Date()
        screeningData.vision_test_date = Date()
        screeningData.hearing_test_date = Date()
        screeningData.last_read_question_id = 0
        
        screeningData.student_name = "" // is a student's first name
        screeningData.family_name = ""
        screeningData.specialist_name = ""
        screeningData.teachers_name = ""
        screeningData.grade = ""
        screeningData.room = ""
        screeningData.comprehension = -1
        screeningData.problem_solving = -1
        screeningData.intelligibility = -1
        
        screeningData.hearing_result = "Passed"
        screeningData.vision_result = "Passed"
        screeningData.gender = "Male"
        
        screeningData.time_limit = 999
        screeningData.target_age = 0
        
        screeningData.grammatical_question_excluded = false
        screeningData.articulation_question_excluded = false
        screeningData.articulation_question_only = false
        
        screeningData.elapsed_time_dic = Dictionary<String, Int>()
        
        screeningData.enthnicity = ""
        screeningData.native_language = ""
        
        screeningData.num_of_prompt_shown = Dictionary<Int, Int>()
        
        screeningData.accuracy_for_category = Dictionary<Int, Double>()
        
        screeningData.removed_categories_id = Set<Int>()
        
        
        return screeningData
    }
    
    func save() {
        appDelegate.saveContext()
    }
    
    func getData() -> [ScreeningData] {
        var screeningDatas = [ScreeningData]()
        let fetchRequest: NSFetchRequest<ScreeningData> = ScreeningData.fetchRequest()
        let sortDescriptor = NSSortDescriptor(key: "student_name", ascending: true)
        fetchRequest.sortDescriptors = [sortDescriptor]
        let context = appDelegate.persistentContainer.viewContext
        fetchResultController = NSFetchedResultsController(fetchRequest: fetchRequest, managedObjectContext: context, sectionNameKeyPath: nil, cacheName: nil)
//        fetchResultController.delegate = self

        do {
        try fetchResultController.performFetch()
        if let fetchedObjects = fetchResultController.fetchedObjects {
            
        screeningDatas = fetchedObjects
            
        }
            } catch {
                print(error)
        }
        return screeningDatas
    }
    
    var sortType: sortBy = sortBy.dates
    
    func deleteAudio(data: ScreeningData) {
        let manager = FileManager.default
        let documentsPath = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0]
        guard let id = info?.id else {
            return
        }
        let directory_path = documentsPath.stringByAppendingPathComponent(path: id)

        if manager.fileExists(atPath: directory_path) {

            do {
                try manager.removeItem(atPath: directory_path)
            } catch let removeError {
                print("ScreeningDataManager---removeError", removeError)
            }
        }


    }
    
    func load(id: String) -> ScreeningData? {
        
        info = getData().filter{ $0.id == id }.first
        if let time_limit = info?.time_limit
        {
            if !(0 <= Int(truncating: time_limit) && Int(truncating: time_limit) <= 999) {
                info!.time_limit = 999
            }
        }
        
        return info
    }
    
    func deleteRecord(identifier: String) {
        for data in getData() {
            if data.id == identifier {
                appDelegate.delete(data)
                deleteAudio(data: data)
            }
        }

        save()
    }
    
    func currentInfo() -> ScreeningData? {
        assert(info != nil, "Screening Info")
        return info
    }
    
    func clear() {
        info = nil
    }
    
}

