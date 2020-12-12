//
//  QuestionDatabaseManager.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 12/11/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation
import UIKit
import CoreData


final class QuestionDatabaseManager: NSObject {
    
    static let shared = QuestionDatabaseManager()
    
    private var screeningDataQuestion:[ScreeningDataQuestion]?
    var fetchResultController: NSFetchedResultsController<ScreeningDataQuestion>!
    
    override init() {
        if let appDelegate = (UIApplication.shared.delegate as? AppDelegate) {
            let request: NSFetchRequest<ScreeningDataQuestion> = ScreeningDataQuestion.fetchRequest()
            let context = appDelegate.persistentContainer.viewContext
            do {
                screeningDataQuestion = try context.fetch(request)
            } catch {
                print("Failed to retrieve record")
                print(error)
            }
        }
        super.init()
    }
    
    var time_limit = 999
    // unlimited
    var selected_category_id = Set<Int>()

    var target_age = 0
    
    var removed_category_id = Set<Int>()

    var categoryInfo = Dictionary<Int, ScreeningDataCategoryInfo>()
    
    var total_duration = 0
    
   
}
