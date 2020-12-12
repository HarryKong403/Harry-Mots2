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


final class QuestionDatabaseManager {
    
    static let shared = QuestionDatabaseManager()
    var time_limit = 999
    // unlimited
    var selected_category_id = Set<Int>()

    var target_age = 0
    
    var removed_category_id = Set<Int>()

    var categoryInfo = Dictionary<Int, ScreeningDataCategoryInfo>()
    
    var total_duration = 0
    
    func getQuestionData() {
        
        let appDel = UIApplication.shared.delegate as? AppDelegate
        
        appDel?.parseCSVFile()
    }
}
