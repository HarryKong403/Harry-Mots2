//
//  Answer+CoreDataProperties.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//
//

import Foundation
import CoreData


extension Answer {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Answer> {
        return NSFetchRequest<Answer>(entityName: "Answer")
    }

    @NSManaged public var id: Int16
    @NSManaged public var memo: String?
    @NSManaged public var result: String?
    @NSManaged public var button: AnyObject?
    @NSManaged public var data: ScreeningData?

}

extension Answer : Identifiable {

}
