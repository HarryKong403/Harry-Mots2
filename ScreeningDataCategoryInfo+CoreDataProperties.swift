//
//  ScreeningDataCategoryInfo+CoreDataProperties.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 12/11/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//
//

import Foundation
import CoreData


extension ScreeningDataCategoryInfo {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ScreeningDataCategoryInfo> {
        return NSFetchRequest<ScreeningDataCategoryInfo>(entityName: "ScreeningDataCategoryInfo")
    }

    @NSManaged public var name: String
    @NSManaged public var num: NSNumber

}

extension ScreeningDataCategoryInfo : Identifiable {

}
