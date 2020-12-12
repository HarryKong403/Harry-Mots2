//
//  Answer+CoreDataProperties.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/15/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//
//

import Foundation
import CoreData


extension Answer {
    
    @nonobjc public class func fetchRequest() -> NSFetchRequest<Answer> {
        return NSFetchRequest<Answer>(entityName: "Answer")
    }
    
    @NSManaged public var button: Array<Int>
    @NSManaged public var id: NSNumber
    @NSManaged public var memo: String
    @NSManaged public var result: String
    @NSManaged public var data: ScreeningData
    
}

extension Answer : Identifiable {

}
