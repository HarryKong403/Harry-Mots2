//
//  ScreeningData+CoreDataProperties.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/15/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//
//

import Foundation
import CoreData


extension ScreeningData {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ScreeningData> {
        return NSFetchRequest<ScreeningData>(entityName: "ScreeningData")
    }

    
    @NSManaged public var id: String
    @NSManaged var comprehension: Int
    @NSManaged var problem_solving: Int
    @NSManaged var intelligibility: Int
    @NSManaged var room: String
    @NSManaged var grade: String
    @NSManaged var specialist_name: String
    @NSManaged var teachers_name: String
    @NSManaged var student_name: String
    @NSManaged var family_name: String
    @NSManaged var hearing_result: String
    @NSManaged var vision_result: String
    @NSManaged var gender: String
    @NSManaged var last_read_question_id: Int
    @NSManaged var screening_date: Date
    @NSManaged var hearing_test_date: Date
    @NSManaged var date_of_birth: Date
    @NSManaged var vision_test_date: Date
    @NSManaged var time_limit: Int
    @NSManaged var target_age: Int
    @NSManaged var answers: NSSet
    
    @NSManaged var grammatical_question_excluded: Bool
    @NSManaged var articulation_questions_excluded: Bool
    @NSManaged var articulation_question_only: Bool

    @NSManaged var elapsed_time_dic: Dictionary<String, Int>

    @NSManaged var native_language: String
    @NSManaged var ethnicity: String
    
    @NSManaged var num_of_prompt_shown: Dictionary<Int, Int>

    @NSManaged var accuracy_for_category: Dictionary<Int, Double>
    @NSManaged var removed_categories_ID: Set<Int>

}

// MARK: Generated accessors for answers
extension ScreeningData {

    @objc(addAnswersObject:)
    @NSManaged public func addToAnswers(_ value: Answer)

    @objc(removeAnswersObject:)
    @NSManaged public func removeFromAnswers(_ value: Answer)

    @objc(addAnswers:)
    @NSManaged public func addToAnswers(_ values: NSSet)

    @objc(removeAnswers:)
    @NSManaged public func removeFromAnswers(_ values: NSSet)

}

extension ScreeningData : Identifiable {

}
