//
//  ScreeningDataOverviewInfo+CoreDataProperties.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 12/11/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//
//

import Foundation
import CoreData


extension ScreeningDataOverviewInfo {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ScreeningDataOverviewInfo> {
        return NSFetchRequest<ScreeningDataOverviewInfo>(entityName: "ScreeningDataOverviewInfo")
    }

    @NSManaged public var category_id: Int32
    @NSManaged public var short_category_name: String?
    @NSManaged public var category_name: String?
    @NSManaged public var num: Int32
    @NSManaged public var pageIndex: Int32

}

extension ScreeningDataOverviewInfo : Identifiable {

}
