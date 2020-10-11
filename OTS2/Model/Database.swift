//
//  Database.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation


/**
 - Parameter category_name: Category name.
 - Parameter num: Number of questions in the category.
 */
struct CategoryInfo {
    var category_name = ""
    var num = 0
}

/**
 Similar to CategoryInfo but it is used after starting screening.

 - Parameter category_name: Category name.
 - Parameter num: Number of questions in the category.
 */
struct OverviewInfo {
    var category_id = 0
    var short_category_name = ""
    var category_name = ""
    var num = 0
    var pageIndex = 0
}

struct Question {
    var id = 0
    var tts_id = 0
    var category_id = 0
    var age = 0
    var category_name = ""
    var short_category_name = ""
    var instruction = ""
    var prompt = ""
    var is_grammatical = ""
    var is_articulation = ""
    var question = ""
    var tts1 = ""
    var tts2 = ""
    var image = ""
    var question_type = 0
    var max_selection = 0
    var auto_recording = ""
    var duration = 0
    var dependency: Int? = nil
    var buttons = [Button]()
}

struct Button {
    var picture: String = ""
    var description: String = ""
}


//  Manage screening questions in a CSV format.

final public class Database {

    static let instance = Database()

    var time_limit = 999
    // unlimited
    var selected_category_id = Set<Int>()

    var target_age = 0
    
    var removed_category_id = Set<Int>()

    var categoryInfo = Dictionary<Int, CategoryInfo>()

    // total duration
    var total_duration = 0

    /// All questions from a CSV file.
    let all_questions = { () -> [Question] in

        // read a csv file
        var questions = [Question]()

        Slps2_Plist.instance.getData().forEach { (dic) in
            
            var que = Question()
            
            if let id_ = dic["id"], let id = Int(id_) {
                que.id = id
            }
            
            if let category_id_ = dic["category_id"], let category_id = Int(category_id_) {
                que.category_id = category_id
            }
            
            if let tts_id_ = dic["tts_id"], let tts_id = Int(tts_id_) {
                que.tts_id = tts_id
            }
            
            if let age_ = dic["age"], let age = Int(age_) {
                que.age = age
            }
            
            if let category_name = dic["category_name"] {
                que.category_name = category_name
            }
            
            if let short_category_name = dic["short_category_name"] {
                que.short_category_name = short_category_name
            }
            
            if let instruction = dic["instruction"] {
                que.instruction = instruction
            }
            
            if let prompt = dic["prompt"] {
                que.prompt = prompt
            }
            
            if let is_articulation = dic["is_articulation"] {
                que.is_articulation = is_articulation
            }

            if let is_grammatical = dic["is_grammatical"] {
                que.is_grammatical = is_grammatical
            }
            
            if let question = dic["question"] {
                que.question = question
            }

            if let tts1 = dic["tts1"] {
                que.tts1 = tts1
            }
            
            if let tts2 = dic["tts2"] {
                que.tts2 = tts2
            }

            if let image = dic["image"] {
                que.image = image
            }
            
            if let question_type_ = dic["question_type"], let question_type = Int(question_type_) {
                que.question_type = question_type
            }

            if let max_selection_ = dic["max_selection"], let max_selection = Int(max_selection_) {
                que.max_selection = max_selection
            }
            
            if let auto_recording = dic["auto_recording"] {
                if EnableContinuousRecordingMode().value == true {
                    que.auto_recording = "yes"
                } else {
                    que.auto_recording = auto_recording
                }
            }

            if let duration_ = dic["duration"], let duration = Int(duration_) {
                que.duration = duration
            }
            
            if let dependency_ = dic["dependency"], let dependency = Int(dependency_) {
                que.dependency = dependency
            }
            
            // Load the button
            for i in 1..<16 {
                var button = Button()
                if let picture = dic["button\(i)"] {
                    button.picture = picture
                }

                if let description = dic["button_description\(i)"] {
                    button.description = description
                }

                if !(button.picture.isEmpty && button.description.isEmpty) {
                    que.buttons.append(button)
                }
            }
            
            questions.append(que)
        }
      /*  let path: String = Bundle.main.path(forResource: "slps2", ofType: "csv")!
        let text = try? String(contentsOfFile: path, encoding: String.Encoding.utf8)
        let csv = CSVSwift(with: text!)
    
        if let keyRows = csv.keyedRows {


            for key in keyRows {
                var q = Question()

                if let id_ = key["id"], let id = Int(id_) {
                    q.id = id
                }

                if let category_id_ = key["category_id"], let category_id = Int(category_id_) {
                    q.category_id = category_id
                }
                
                if let tts_id_ = key["tts_id"], let tts_id = Int(tts_id_) {
                    q.tts_id = tts_id
                }

                if let age_ = key["age"], let age = Int(age_) {
                    q.age = age
                }

                if let category_name = key["category_name"] {
                    q.category_name = category_name.replacingOccurrences(of: "\"\"", with: "\"")
                }

                if let short_category_name = key["short_category_name"] {
                    q.short_category_name = short_category_name.replacingOccurrences(of: "\"\"", with: "\"")
                }

                if let instruction = key["instruction"] {
                    q.instruction = instruction.replacingOccurrences(of: "\"\"", with: "\"")
                }

                if let prompt = key["prompt"] {
                    q.prompt = prompt.replacingOccurrences(of: "\"\"", with: "\"")
                }

                if let is_articulation = key["is_articulation"] {
                    q.is_articulation = is_articulation
                }

                if let is_grammatical = key["is_grammatical"] {
                    q.is_grammatical = is_grammatical
                }

                if let question = key["question"] {
                    q.question = question.replacingOccurrences(of: "\"\"", with: "\"")
                }

                if let tts1 = key["tts1"] {
                    q.tts1 = tts1
                }

                if let tts2 = key["tts2"] {
                    q.tts2 = tts2
                }

                if let image = key["image"] {
                    q.image = image
                }

                if let question_type_ = key["question_type"], let question_type = Int(question_type_) {
                    q.question_type = question_type
                }

                if let max_selection_ = key["max_selection"], let max_selection = Int(max_selection_) {
                    q.max_selection = max_selection
                }

                if let auto_recording = key["auto_recording"] {
                    if EnableContinuousRecordingMode().value == true {
                        q.auto_recording = "yes"
                    } else {
                        q.auto_recording = auto_recording
                    }
                }

                if let duration_ = key["duration"], let duration = Int(duration_) {
                    q.duration = duration
                }

                if let dependency_ = key["dependency"], let dependency = Int(dependency_) {
                    q.dependency = dependency
                }

                // Load the button
                for i in 1..<16 {
                    var b = Button()
                    if let picture = key["button\(i)"] {
                        b.picture = picture
                    }

                    if let description = key["button_description\(i)"] {
                        b.description = description
                    }

                    if !(b.picture.isEmpty && b.description.isEmpty) {
                        q.buttons.append(b)
                    }
                }

                questions.append(q)
            }

        } */

        return questions
    }()

    var Questions = [Question]()
    var overviewInfo = [OverviewInfo]()


    private init() {

        Questions = all_questions
    }


    // MARK: -  Methods for filtering questions
    
    // SLPS needs to restore questions that were selected when an user created a new screening record.
    var selected_question_id = Set<Int>()

    func restoreAllQuestions() {
        Questions = all_questions
    }

    // Based on settings, drop unnesessary questions.
    func dropExcludedQuestions() {
        // If the user decided to show only articulation questions
        // Remove all questions except Articulation == yes
        if ShowArticulationQuestions().value == true && OnlyDoArticulationQuestions().value == true {

            Questions = Questions.filter {
                $0.is_articulation == "yes"
            }

        } else {
            // Hide grammartical questions
            // Remove all questions except is_grammatical == no
            if ShowGrammaticalQuestions().value == false {

                Questions = Questions.filter {
                    $0.is_grammatical == "no"
                }
            }

            // Hide Articulation
            if ShowArticulationQuestions().value == false {

                Questions = Questions.filter {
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

        Questions = Questions.filter({ (Question) -> Bool in
            Question.age <= maxAge
        })
        
        Questions = Questions.filter({ (Question) -> Bool in
            Question.age >= minAge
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
            let questions_in_selected_catgories = Questions.filter {
                $0.category_id == key
            }
            questions_in_selected_catgories.forEach {
                array.append(($0.id, $0.dependency))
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

        Questions = Questions.filter {
            questionIDs_to_be_shown.contains($0.id)
        }

        loadQuestions()
        getOverviewInfo()
    }

    func getQuestions() -> [Question] {
        return Questions
    }



    var rspQuestions = [Question]()
    var grammarticalQuestions = [Question]()
    var articulationQuestions = [Question]()

    func loadAllQuestions() {

        if rspQuestions.count == 0 && grammarticalQuestions.count == 0 && articulationQuestions.count == 0 {

            for question in all_questions {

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


    private func loadQuestions() {

        //TODO: in case Questions.count != 0, recover error.
        assert(Questions.count != 0, "new table is empty")
    }


    private func getOverviewInfo() {

        // initialize
        overviewInfo = [OverviewInfo]()

        // get category id and name
        var categorySet = Set<Int>()

        Questions.forEach {
            categorySet.insert($0.category_id)
        }

        for each in categorySet {
            let tableForCategory = Questions.filter {
                $0.category_id == each
            }

            var overview = OverviewInfo()
            overview.category_id = each
            overview.short_category_name = tableForCategory.first?.short_category_name ?? ""
            overview.category_name = tableForCategory.first?.category_name ?? ""
            overview.num = tableForCategory.count
            overviewInfo.append(overview)
        }

        overviewInfo.sort(by: { $0.category_id < $1.category_id })

        let table = getQuestionTable()

        for i in 0..<overviewInfo.count {

            let id = overviewInfo[i].category_id

            // the first index of the category; that is a destination of jump
            var minPageIndex = 999999999

            for (key, value) in table {
                if value.category_id == id && key < minPageIndex {
                    minPageIndex = key
                }
            }

            overviewInfo[i].pageIndex = minPageIndex
        }
    }




    // MARK: - Methods for loading
    func load_questions_by_id(selectedQuestionIDs: [Int]) {
        Questions = all_questions.filter {
            selectedQuestionIDs.contains($0.id)
        }

        getOverviewInfo()
    }


    // MARK: - for result
    func getQuestionIDs(forId: Int) -> [Int] {
        let questionIDs = Questions.filter {
            $0.category_id == forId
        }.map {
            $0.id
        }

        return questionIDs
    }


    func getQuestionTable() -> Dictionary<Int, Question> {

        // the "upcoming category" page should be nil
        var questionTable = Dictionary<Int, Question>()

        loadQuestions()

        // If Continuous Recording Mode is enabled, don't show the "upcoming category" page
        if EnableContinuousRecordingMode().value == true {
            for i in 0..<Questions.count {
                questionTable[i] = Questions[i]
            }

            return questionTable
        } else {
            // find a position that
            // 1. category_id is changed.
            // 2. auto_recording == yes
            let num_of_questions = Questions.count
            var pageCount = 0
            for i in 0..<num_of_questions {

                questionTable[pageCount] = Questions[i]
                pageCount += 1

                // Unless there is no next page
                if i + 1 != num_of_questions {
                    // if the category_id of next page is different from current category_id and auto_recording becomes yes
                    // Add the "upcoming category" page
                    if (Questions[i].auto_recording == "no" && Questions[i + 1].auto_recording == "yes") || (Questions[i].category_id != Questions[i + 1].category_id && Questions[i + 1].auto_recording == "yes") {
                        pageCount += 1
                    }
                }
            }

            return questionTable

        }
    }
}


// MARK: - Here is the routine to select a category and pick up the problem

extension Database {
    // Find the number of questions for each category

    func updateSelectedQuestionsOfCategory() -> Dictionary<Int, Int> {
        var dict = Dictionary<Int, Int>()


        // The number of questions : selected_category_id Total number of questions in the category
        // min( 1.0, Double(time_limit) / Double(total) ) To calculate
        // Use this result to determine the number of questions in the selected category
        // If the ratio of questions, for example 0.5, is selected, 1 in 2 questions (at least 1 question)
        //TODO: It is calculated many times even though it is not necessary

        let total = totalDuration()

        // Percentage of problems picked up from each category
        let pickUpPercentage = min(1.0, Double(time_limit * 60) / Double(total))

        for (key, value) in getCategoryList() {
            // Do you have a question?
            if (selected_category_id.contains(key)) {
                dict[key] = Int(ceil(pickUpPercentage * Double(value.num)))
            }
        }

        return dict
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




    // MARK: - Below, a group of methods used when selecting a category when starting a new one
    func getCategoryList() -> Dictionary<Int, CategoryInfo> {
        // Hit the DB only when it is not initialized
        // Other methods to initialize may be needed
        if categoryInfo.count == 0 {

            // get category id and name
            var categorySet = Set<Int>()

            // Of the existing category Set
            Questions.forEach {
                categorySet.insert($0.category_id)
            }

            // 1 Extract only one category
            for each in categorySet {
                let categoryTable = Questions.filter {
                    $0.category_id == each
                }
                var category = CategoryInfo()

                category.num = categoryTable.count
                category.category_name = categoryTable.first?.category_name ?? ""
                categoryInfo[each] = category
            }
        }

        return categoryInfo
    }

    func initializeSelectedCategoryIDs() {
        // update category list
        categoryInfo = Dictionary<Int, CategoryInfo>()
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
                    title = category.category_name + " - \(selected_num_of_questions) / \(category.num)"
                } else {
                    title = category.category_name
                }
            } else {
                title = category.category_name
            }
        }


        return title
    }
    
    func getDeselectedCategoriesTitle(id: Int) -> String {
        var title = ""
        let list = getCategoryList()
        
        if let category = list[id] {
            title = category.category_name
        }
        
        return title
    }


    // selected_category_id Count the number of problems in
    // The unit is seconds

    func totalDuration() -> Int {
        if total_duration == 0 {
            for id in selected_category_id {

                Questions.filter {
                    $0.category_id == id
                }.forEach {
                    total_duration += $0.duration
                }

            }
        }

        return total_duration

    }

    func countQuestions() -> Int {
        return Questions.filter {
            selected_category_id.contains($0.category_id)
        }.count
    }
}
