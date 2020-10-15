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

    @NSManaged public var accuracy_for_category: Dictionary<Int, Double>?
    @NSManaged public var articulation_question_excluded: NSNumber?
    @NSManaged public var articulation_question_only: NSNumber?
    @NSManaged public var comprehension: NSDecimalNumber?
    @NSManaged public var date_of_birth: Date?
    @NSManaged public var elapsed_time: NSNumber?
    @NSManaged public var elapsed_time_dic: Dictionary<String, Int>?
    @NSManaged public var enthnicity: String?
    @NSManaged public var family_name: String?
    @NSManaged public var gender: String?
    @NSManaged public var grade: String?
    @NSManaged public var grammatical_question_excluded: NSNumber?
    @NSManaged public var hearing_result: String?
    @NSManaged public var hearing_test_date: Date?
    @NSManaged public var id: String?
    @NSManaged public var intelligibility: Int16
    @NSManaged public var last_read_question_id: NSNumber?
    @NSManaged public var native_language: String?
    @NSManaged public var num_of_prompt_shown: Dictionary<Int, Int>?
    @NSManaged public var problem_solving: NSDecimalNumber?
    @NSManaged public var removed_categories_id: Set<Int>?
    @NSManaged public var room: String?
    @NSManaged public var screening_date: Date?
    @NSManaged public var specialist_name: String?
    @NSManaged public var student_name: String?
    @NSManaged public var target_age: NSNumber?
    @NSManaged public var teachers_name: String?
    @NSManaged public var time_limit: NSNumber?
    @NSManaged public var vision_result: String?
    @NSManaged public var vision_test_date: Date?
    @NSManaged public var answers: NSSet?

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
