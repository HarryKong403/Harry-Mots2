//
//  ScreeningData+CoreDataProperties.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//
//

import Foundation
import CoreData


extension ScreeningData {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ScreeningData> {
        return NSFetchRequest<ScreeningData>(entityName: "ScreeningData")
    }

    @NSManaged public var accuracy_for_category: AnyObject?
    @NSManaged public var articulation_question_only: Bool
    @NSManaged public var articulation_question_excluded: Bool
    @NSManaged public var comprehension: NSDecimalNumber?
    @NSManaged public var date_of_birth: Date?
    @NSManaged public var elapsed_time: Int16
    @NSManaged public var elapsed_time_dic: AnyObject?
    @NSManaged public var enthnicity: String?
    @NSManaged public var family_name: String?
    @NSManaged public var gender: String?
    @NSManaged public var grade: String?
    @NSManaged public var grammatical_question_excluded: Bool
    @NSManaged public var hearing_result: String?
    @NSManaged public var hearing_test_date: Date?
    @NSManaged public var id: String?
    @NSManaged public var intelligibility: NSDecimalNumber?
    @NSManaged public var last_read_question_id: Int16
    @NSManaged public var native_language: String?
    @NSManaged public var num_of_prompt_shown: NSObject?
    @NSManaged public var problem_solving: NSDecimalNumber?
    @NSManaged public var removed_categories_id: AnyObject?
    @NSManaged public var room: String?
    @NSManaged public var screening_date: Date?
    @NSManaged public var specialist_name: String?
    @NSManaged public var student_name: String?
    @NSManaged public var target_age: Int16
    @NSManaged public var teachers_name: String?
    @NSManaged public var time_limit: Int16
    @NSManaged public var vision_result: String?
    @NSManaged public var vision_test_date: Date?
    @NSManaged public var answers: Answer?

}

extension ScreeningData : Identifiable {

}
