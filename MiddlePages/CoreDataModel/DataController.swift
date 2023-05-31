//
//  DataController.swift
//  MiddlePages
//
//  Created by Nathaniel Law on 5/22/23.
//

import Foundation
import CoreData

class DataController: ObservableObject {
    let container = NSPersistentContainer(name: "DataModel")
    
    init() {
        container.loadPersistentStores { description, error in
            if let error = error {
                print("Core Data failed to load with error \(error.localizedDescription)")
            }
        }
    }
}
