//
//  ScreeningDataQuestion+CoreDataProperties.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 12/11/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//
//

import Foundation
import CoreData


extension ScreeningDataQuestion {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ScreeningDataQuestion> {
        return NSFetchRequest<ScreeningDataQuestion>(entityName: "ScreeningDataQuestion")
    }

    @NSManaged public var age: NSNumber
    @NSManaged public var auto_recording: String
    @NSManaged public var category_id: NSNumber
    @NSManaged public var category_name: String
    @NSManaged public var dependency: NSNumber
    @NSManaged public var duration: NSNumber
    @NSManaged public var id: NSNumber
    @NSManaged public var image: String
    @NSManaged public var instruction: String
    @NSManaged public var is_articulation: String
    @NSManaged public var is_grammatical: String
    @NSManaged public var max_selection: NSNumber
    @NSManaged public var prompt: String
    @NSManaged public var question: String
    @NSManaged public var question_type: NSNumber
    @NSManaged public var short_category_name: String
    @NSManaged public var tts_id: NSNumber
    @NSManaged public var tts1: String
    @NSManaged public var tts2: String
    @NSManaged public var buttons: Set<ScreeningDataButton>?

}

// MARK: Generated accessors for buttons
extension ScreeningDataQuestion {

    @objc(addButtonsObject:)
    @NSManaged public func addToButtons(_ value: ScreeningDataButton)

    @objc(removeButtonsObject:)
    @NSManaged public func removeFromButtons(_ value: ScreeningDataButton)

    @objc(addButtons:)
    @NSManaged public func addToButtons(_ values: NSSet)

    @objc(removeButtons:)
    @NSManaged public func removeFromButtons(_ values: NSSet)

}

extension ScreeningDataQuestion : Identifiable {

}
