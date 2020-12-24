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
    
    var screeningDataQuestions: [ScreeningDataQuestion]?
    var screeningOverviewInfo: [ScreeningDataOverviewInfo]?
    var fetchResultControllerOverview: NSFetchedResultsController<ScreeningDataOverviewInfo>!
    var fetchResultController: NSFetchedResultsController<ScreeningDataQuestion>!
    
    var fetchResultControllerCategory: NSFetchedResultsController<ScreeningDataCategoryInfo>!
    var screeningCategoryInfo: [ScreeningDataCategoryInfo]?
    
    override init() {
        // fetch Questions
        if let appDelegate = (UIApplication.shared.delegate as? AppDelegate) {
            let request: NSFetchRequest<ScreeningDataQuestion> = ScreeningDataQuestion.fetchRequest()
            let context = appDelegate.persistentContainer.viewContext
            do {
                screeningDataQuestions = try context.fetch(request)
            } catch {
                print("Failed to retrieve record")
                print(error)
            }
        }
        
        // fetch Overview
        if let appDelegate = (UIApplication.shared.delegate as? AppDelegate) {
            let request: NSFetchRequest<ScreeningDataOverviewInfo> = ScreeningDataOverviewInfo.fetchRequest()
            let context = appDelegate.persistentContainer.viewContext
            
            do {
                screeningOverviewInfo = try context.fetch(request)
            } catch {
                print("Failed to retrieve record")
                print(error)
            }
        }
        
        // fetch category info
        if let appDelegate = (UIApplication.shared.delegate as? AppDelegate) {
            let request: NSFetchRequest<ScreeningDataCategoryInfo> = ScreeningDataCategoryInfo.fetchRequest()
            let context = appDelegate.persistentContainer.viewContext
            
            do {
                screeningCategoryInfo = try context.fetch(request)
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
    
    var selected_question_id = Set<Int>()
   
    // MARK: -  Methods for filtering questions
    
    // SLPS needs to restore questions that were selected when an user created a new screening record.
    
    // Based on settings, drop unnesessary questions.
    func dropExcludedQuestions() {
        // If the user decided to show only articulation questions
        // Remove all questions except Articulation == yes
        if ShowArticulationQuestions().value == true && OnlyDoArticulationQuestions().value == true {
            
            screeningDataQuestions = screeningDataQuestions?.filter {
                $0.is_articulation == "yes"
            }
        } else {
            // Hide grammartical questions
            // Remove all questions except is_grammatical == no
            if ShowGrammaticalQuestions().value == false {
                screeningDataQuestions = screeningDataQuestions?.filter {
                    $0.is_grammatical == "no"
                }
            }
            
            // Hide Articulation
            if ShowArticulationQuestions().value == false {
                screeningDataQuestions = screeningDataQuestions?.filter {
                    $0.is_articulation == "no"
                }
            }
        }
    }
    
    // Filter questions based on age and set an internal paramater named target_age to maxAge. target_age is used for setting the save data.
    //
    // Questions = Questions.filter might cause a bug. We might have to unite filter methods. There are other filter functions such as dropExcludedQuestions().
    
    // - Parameter maxAge: The screener will show questions less or equal than maxAge questions.
    
    func setAge(minAge: Int, maxAge: Int) {
        target_age = maxAge
        screeningDataQuestions = screeningDataQuestions?.filter({ (question) -> Bool in
            question.age.intValue <= maxAge
        })
        screeningDataQuestions = screeningDataQuestions?.filter({ (question) -> Bool in
            question.age.intValue >= minAge
        })
        
        initializeSelectedCategoryIDs()
    }
    
    // After category selection, this function filters unselected questions.
    func pickupQuestions() {
    // Dictionary<category ID, number of questions in the category>
        let dict = updateSelectedQuestionsOfCategory()

        var questionIDs_to_be_shown = Array<Int>()

        for (key, value) in dict {

            // Filter selected category questions
            var array = [(id: Int, dependency: Int?)]()
            let questions_in_selected_catgories = screeningDataQuestions?.filter {
                $0.category_id.intValue == key
            }
            questions_in_selected_catgories?.forEach {
                array.append(($0.id.intValue, $0.dependency.intValue))
            }

            // random shuffle in order to show different questions every time.
            shuffle(array: &array)

            // Because app decides to show n (value) questions in the category, make the array size to n.
            array = array.prefix(value).map {
                $0
            }
            questionIDs_to_be_shown += array.map {
                $0.0
            } + array.compactMap {
                $0.1
            }
        }

        // Delete duplicated questions
        let orderedSet = NSOrderedSet(array: questionIDs_to_be_shown)
        questionIDs_to_be_shown = orderedSet.array as! [Int]

        screeningDataQuestions = screeningDataQuestions?.filter {
            questionIDs_to_be_shown.contains($0.id.intValue)
        }

        loadQuestions()
        getOverviewInfo()
    }
    
    func getQuestions() -> [ScreeningDataQuestion] {
        return screeningDataQuestions!
    }
    
    var rspQuestions = [ScreeningDataQuestion]()
    var grammarticalQuestions = [ScreeningDataQuestion]()
    var articulationQuestions = [ScreeningDataQuestion]()
    
    func loadAllQuestions() {
        if rspQuestions.count == 0 && grammarticalQuestions.count == 0 && articulationQuestions.count == 0 {
            if let questions = screeningDataQuestions {
            for question in questions {
                if question.is_grammatical != "yes" && question.is_articulation != "yes" {
                    rspQuestions.append(question)
                    continue
                }
                
                if question.is_grammatical == "yes" {
                    grammarticalQuestions.append(question)
                    continue
                }
                
                if question.is_articulation == "yes" {
                    articulationQuestions.append(question)
                    continue
                }
            }
            }
        }
    }
    
    private func loadQuestions() {
        //TODO: in case Questions.count != 0, recover error.
        assert(screeningDataQuestions?.count != 0, "new table is empty")
    }
    
    private func getOverviewInfo() {


        // get category id and name
        var categorySet = Set<Int>()

        screeningDataQuestions?.forEach {
            categorySet.insert($0.category_id.intValue)
        }

        for each in categorySet {
            let tableForCategory = screeningDataQuestions?.filter {
                $0.category_id == each as NSNumber
            }

            let overview = ScreeningDataOverviewInfo()
            overview.category_id = each as NSNumber
            overview.short_category_name = tableForCategory?.first?.short_category_name ?? ""
            overview.category_name = tableForCategory?.first?.category_name ?? ""
            overview.num = tableForCategory!.count as NSNumber
            screeningOverviewInfo!.append(overview)
        }

        screeningOverviewInfo?.sort(by: { $0.category_id.intValue < $1.category_id.intValue })

        let table = getQuestionTable()

        for i in 0..<screeningOverviewInfo!.count {

            let id = screeningOverviewInfo![i].category_id

            // the first index of the category; that is a destination of jump
            var minPageIndex = 999999999

            for (key, value) in table {
                if value.category_id == id && key < minPageIndex {
                    minPageIndex = key
                }
            }

            screeningOverviewInfo![i].pageIndex = minPageIndex as NSNumber
        }
    }

    func getQuestionTable() -> Dictionary<Int, ScreeningDataQuestion> {
        
        // the "upcoming category" page should be nil
        var questionTable = Dictionary<Int, ScreeningDataQuestion>()
        
        loadQuestions()
        
        // If Continuous Recording Mode is enabled, don't show the "upcoming category" page
        if EnableContinuousRecordingMode().value == true {
            for i in 0..<screeningDataQuestions!.count {
                questionTable[i] = screeningDataQuestions![i]
            }

            return questionTable
        } else {
            // find a position that
            // 1. category_id is changed.
            // 2. auto_recording == yes
            let num_of_questions = screeningDataQuestions!.count
            var pageCount = 0
            for i in 0..<num_of_questions {

                questionTable[pageCount] = screeningDataQuestions![i]
                pageCount += 1

                // Unless there is no next page
                if i + 1 != num_of_questions {
                    // if the category_id of next page is different from current category_id and auto_recording becomes yes
                    // Add the "upcoming category" page
                    if (screeningDataQuestions![i].auto_recording == "no" && screeningDataQuestions![i + 1].auto_recording == "yes") || (screeningDataQuestions![i].category_id != screeningDataQuestions![i + 1].category_id && screeningDataQuestions![i + 1].auto_recording == "yes") {
                        pageCount += 1
                    }
                }
            }

            return questionTable

        }
    }
}
