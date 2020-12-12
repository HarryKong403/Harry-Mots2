//
//  ScreeningDataButton+CoreDataProperties.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 12/11/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//
//

import Foundation
import CoreData


extension ScreeningDataButton {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ScreeningDataButton> {
        return NSFetchRequest<ScreeningDataButton>(entityName: "ScreeningDataButton")
    }

    @NSManaged public var button_description: String?
    @NSManaged public var picture: String?
    @NSManaged public var data: ScreeningDataQuestion?

}

extension ScreeningDataButton : Identifiable {

}
