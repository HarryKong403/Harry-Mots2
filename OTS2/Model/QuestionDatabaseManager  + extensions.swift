//
//  QuestionDatabaseManager  + extensions.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 12/12/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation
import UIKit
import CoreData

// MARK: - Here is the routine to select a category and pick up the problem
extension QuestionDatabaseManager {
    
    
    // Find the number of questions for each category
    func updateSelectedQuestionsOfCategory() -> Dictionary<Int, Int> {
        var dict = Dictionary<Int, Int>()
        
        // The number of questions : selected_category_id Total number of questions in the category
        // min( 1.0, Double(time_limit) / Double(total) ) To calculate
        // Use this result to determine the number of questions in the selected category
        // If the ratio of questions, for example 0.5, is selected, 1 in 2 questions (at least 1 question)
        //TODO: It is calculated many times even though it is not necessary
        let total_duration = totalDuration()
        
        // Percentage of problems picked up from each category
        let pickUpPercentage = min(1.0, Double(time_limit * 60) / Double(total_duration))
        for (key, value) in getCategoryList() {
            // Do you have a question?
            if (selected_category_id.contains(key)) {
                dict[key] = Int(ceil(pickUpPercentage * Double(value.num.intValue)))
            }
        }
        
        return dict
    }
    
    // selected_category_id Count the number of problems in
    // The unit is seconds
    func totalDuration() -> Int {
        if total_duration == 0 {
            for id in selected_category_id {
                screeningDataQuestions?.filter {
                    $0.category_id == id as NSNumber
                }.forEach {
                    total_duration += $0.duration.intValue
                }
            }
        }
        return total_duration
    }
    
    func shuffle(array: inout [(id: Int, dependency: Int?)]) {

        for k in array.indices {
            // pick a random p between k and array.count - 1
            // arc4random_uniform(3) may return 0, 1 or 2 but not 3.

            // 0, 1, 2, 3
            // 1, 2, 3 -> [0, 1, 2] + 1
            // 2, 3 -> [0, 1] + 2

            let p = (Int)(arc4random_uniform(UInt32(array.count - k))) + k
            if (k != p) {
                array.swapAt(k, p)
            }
        }
    }
    
    func addSelectedCategory(category_id: Int) {
        selected_category_id.insert(category_id)
        total_duration = 0 // reinitialize
    }
    
    func removeSelectedCategory(category_id: Int) {
        removed_category_id.insert(category_id)  // tracking which categories are deselected
        selected_category_id.remove(category_id)
        total_duration = 0 // reinitialize
        
    }
    
    func countQuestions() -> Int {
        
        return (screeningDataQuestions?.filter {
            selected_category_id.contains($0.category_id.intValue)
        }.count)!
    }
    
    // MARK: - Below, a group of methods used when selecting a category when starting a new one
    func getCategoryList() -> Dictionary<Int, ScreeningDataCategoryInfo> {
        // Hit the DB only when it is not initialized
        // Other methods to initialize may be needed
        if categoryInfo.count == 0 {
            
            // get category id and name
            var categorySet = Set<Int>()
            
            // Of the existing category Set
            screeningDataQuestions?.forEach {
                categorySet.insert($0.category_id.intValue)
            }
            
            // 1 Extract only one category
            for each in categorySet {
                let categoryTable = screeningDataQuestions?.filter {
                    $0.category_id == each as NSNumber
                }
                let category = ScreeningDataCategoryInfo()
                
                category.num = NSNumber(value: categoryTable!.count)
                category.name = categoryTable?.first?.category_name ?? ""
                categoryInfo[each] = category
            }
        }
        return categoryInfo
    }
    
    func initializeSelectedCategoryIDs() {
        
        // update category list
        categoryInfo = Dictionary<Int, ScreeningDataCategoryInfo>()
        _ = getCategoryList()
        
        // clear
        selected_category_id = Set<Int>()
        for (key, value) in categoryInfo {
            // num What is 0?
            // agenThe number of questions that are filtered and belong to the category is 0
            if (value.num != 0) {
                selected_category_id.insert(key)
            }
        }
    }
    
    func getTitle(id: Int) -> String {
        
        // Dictionary<ID, Number of questions in that category>
        let dict = updateSelectedQuestionsOfCategory()
        var title = ""
        let list = getCategoryList()
        
        if let category = list[id] {
            // Do you have a question?
            if (selected_category_id.contains(id)) {
                if let selected_num_of_questions = dict[id] {
                    title = category.name + " - \(selected_num_of_questions) / \(category.num)"
                } else {
                    title = category.name
                }
            } else {
                title = category.name
            }
        }
        return title
    }
    
    func getDeselectedCategoriesTitle(id: Int) -> String {
        var title = ""
        let list = getCategoryList()
        
        if let category = list[id] {
            title = category.name
        }
        
        return title
    }
}



