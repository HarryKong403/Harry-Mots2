//
//  TableDataSourceOfResult.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import TextAttributes

class TableDataSourceOfResult: NSObject, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if (tableView.tag == 1000) {
            return numberOfRowsOfInfomationTable()
        } else if (tableView.tag == 2000) {
            return numberOfRowsOfSummaryTable()
        }
        
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        var cell = UITableViewCell()
        
        if (tableView.tag == 1000) {
            cell = cellOfInformationTable(indexPath: indexPath)
        } else if (tableView.tag == 2000) {
            cell = cellOfSummaryTable(indexPath: indexPath)
        }
        cell.textLabel?.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        cell.textLabel?.textColor = UIColor.darkGray
        return cell
    }
    
    // MARK: - Info
    fileprivate func numberOfRowsOfInfomationTable() -> Int {
        //return 10
        return 11
    }
    
    fileprivate func cellOfInformationTable(indexPath: IndexPath) -> UITableViewCell {
        
        let cell = UITableViewCell(style: UITableViewCell.CellStyle.value1, reuseIdentifier: "cell")
        if let info = ScreeningDataManager.instance.currentInfo() {
            let formatter = DateFormatter()
            
            // adding time in here
            switch(indexPath.row) {
            case 0:
                cell.textLabel!.text = "Screening Date"
                formatter.dateFormat = "yyyy/MM/dd HH:mm:ss"
                if let screeningDate = info.screening_date {
                    let date = formatter.string(from: screeningDate)
                    cell.detailTextLabel!.text = date
                }
                
            // overall screening time (became case 1 while the rest increase by 1)
            case 1:
                cell.textLabel!.text = "Screening Time"
                // formatter.dateFormat = "HH:mm:ss"
                let time = Auxiliary.durationAsString(duration: info.getDuration())
                cell.detailTextLabel!.text = time
                
            case 2:
                cell.textLabel!.text = "Child's Name"
                if let studentName = info.student_name, let familyName = info.family_name {
                cell.detailTextLabel!.text = "\(studentName) \(familyName)"
                }
                
            case 3:
                cell.textLabel!.text = "Date of Birth"
                formatter.dateFormat = "yyyy/MM/dd"
                if let dateOfBirth = info.date_of_birth {
                    let date = formatter.string(from: dateOfBirth)
                    cell.detailTextLabel!.text = date
                }
                
            case 4:
                cell.textLabel!.text = "Age"
                cell.detailTextLabel!.text = String(info.age_string())
                
            case 5:
                cell.textLabel!.text = "Clinician's Name"
                cell.detailTextLabel!.text = info.specialist_name
                
            case 6:
                cell.textLabel!.text = "Teacher's Name"
                cell.detailTextLabel!.text = info.teachers_name
                
            case 7:
                cell.textLabel!.text = "Screening Location"
                cell.detailTextLabel!.text = info.room
                
            case 8:
                cell.textLabel!.text = "Grade"
                cell.detailTextLabel!.text = info.grade
                
            case 9:
                cell.textLabel!.text = "Vision Test"
                if let testVisionDate = info.vision_test_date, let testVisionResult = info.vision_result, let screeningDate = info.screening_date {
                    cell.detailTextLabel?.attributedText = Auxiliary.handleHtml(string: Auxiliary.twoYearCheck(date: testVisionDate, screeningDate: screeningDate, age: info.age().year, result: testVisionResult))
                }
                
            case 10:
                cell.textLabel!.text = "Hearing Test"
                if let hearingTestDate = info.hearing_test_date, let screeningDate = info.screening_date, let hearingResult = info.hearing_result {
                    cell.detailTextLabel?.attributedText = Auxiliary.handleHtml(string: Auxiliary.twoYearCheck(date: hearingTestDate, screeningDate: screeningDate, age: info.age().year, result: hearingResult))
                }
                
            default:
                cell.textLabel!.text = "other"
            }
            
        }
        
        return cell
    }
    
    
    
    // MARK: - Summary
    fileprivate func numberOfRowsOfSummaryTable() -> Int {
        
        return Database.instance.overviewInfo.count + 9
    }
    
    fileprivate func cellOfSummaryTable(indexPath: IndexPath) -> UITableViewCell {
        
        let cell = UITableViewCell(style: UITableViewCell.CellStyle.value1, reuseIdentifier: "cell")
        let overviews = Database.instance.overviewInfo
        let count = overviews.count
        
        if let info = ScreeningDataManager.instance.currentInfo() {
            
            if (indexPath.row < count) {
                
                let overview = overviews[indexPath.row]
                
                cell.textLabel?.text = overview.category_name + ":"
                
                if let accuracy = info.accuracy(categoryID: overview.category_id) {
                    
                    cell.detailTextLabel?.text = String(format: "%.1f", String(accuracy * 100) + "%Passed")
                    
                } else {
                    cell.detailTextLabel?.text = "Not Answered yet."
                }
                
            } else {
                
                switch (indexPath.row) {
                case count:
                    cell.textLabel?.text = "Total Score:"
                    let attributedTextFont = TextAttributes().font(name: "AvenirNext-Bold", size: 17)
                    cell.detailTextLabel?.attributedText = NSAttributedString(string: calculateTotalPercentage(), attributes: attributedTextFont)
                case count + 1:
                    cell.textLabel?.text = "Total Percentage:"
                    let attributedText = TextAttributes()
                        .font(name: "AvenirNext-Bold", size: 17)
                    cell.detailTextLabel?.attributedText = NSAttributedString(string: calculateTotalPercentage(), attributes: attributedText)
                case count + 2:
                    let question_num = Database.instance.getQuestions().count
                    cell.textLabel?.text = "Question(s) not answered:"
                    cell.detailTextLabel?.text = "\(numOfNotAnsweredQuestion()) of \(question_num) questions unanswered."
                case count + 3:
                    cell.textLabel?.text = "Tested age range:"
                    switch info.target_age {
                    case 3:
                        cell.detailTextLabel?.text = "2-3"
                    case 5:
                        cell.detailTextLabel?.text = "3-5"
                    case 7:
                        cell.detailTextLabel?.text = "5-7"
                    case 9:
                        cell.detailTextLabel?.text = "6-9"
                    case 10:
                        cell.detailTextLabel?.text = "7-10"
                    default:
                        break
                    }
                case count + 4:
                    cell.textLabel?.text = "Duration:"
                    cell.detailTextLabel?.text = calculate_Duration()
                    
                case count + 5:
                    cell.textLabel?.text = "Time limit:"
                    
                    if info.time_limit == 999 {
                        cell.detailTextLabel?.text = "Unlimited."
                    } else {
                        if let timeLimit = info.time_limit {
                            cell.detailTextLabel?.text = "\(timeLimit) minutes."
                        }
                    }
                case count + 6:
                    cell.textLabel?.text = "Excluded categories:"
                    cell.detailTextLabel?.text = getExcludedCategoryName()
                case count + 7:
                    cell.textLabel?.text = "Most not answered category:"
                    if getMostNotAnsweredByCategoryName().isEmpty {
                        cell.detailTextLabel?.text = "None"
                    }
                    else {
                        cell.detailTextLabel?.text = getMostNotAnsweredByCategoryName()
                    }
                    
                case count + 8:
                    cell.textLabel?.text = "Number of times that prompts are shown:"
                    cell.detailTextLabel?.text = "\(getNumberOfPromptShown()) prompt"
                default:
                    break
                }
                
            }
        }
        return cell
    }
    
    
    // MARK: - Related Calculated
    fileprivate func calculateTotalPercentage() -> String {
        
        let score = totalScore()
        if (score.1 == 0) {
            return "Not Answered yet"
        } else {
            let percentage = Double(score.0) / Double(score.1)
            let formatted = String(format: "%.2f", percentage * 100)
            return (formatted as String) + "%Passed"
        }
    }
    
    fileprivate func numOfNotAnsweredQuestion() -> Int {
        
        var unAnswered = 0
        
        for (id, _) in Database.instance.getCategoryList() {
            unAnswered += numOfNotAnsweredInCategory(category_id: id)
        }
        return unAnswered
    }
    
    fileprivate func numOfNotAnsweredInCategory(category_id: Int) -> Int {
        
        var unAnswered = 0
        if let info = ScreeningDataManager.instance.currentInfo() {
            for question in Database.instance.getQuestions() {
                if question.category_id == category_id {
                    if let answer = info.find_answer_by_question_id(id: category_id) {
                        if answer.result == "unanswered" {
                            unAnswered += 1
                        }
                    }
                }
            }
        }
        return unAnswered
    }
    
    fileprivate func totalScore() -> (passed: Int, answered: Int) {
        
        var passed = 0
        var answered = 0
        if let info = ScreeningDataManager.instance.currentInfo() {
            if let answers = info.answers {
                for answer in answers {
                    if answer is Answer {
                        if (answer as! Answer).result == "Passed" {
                            answered += 1
                            passed += 1
                        }
                        
                        if (answer as! Answer).result == "Failed" {
                            answered += 1
                        }
                    }
                }
            }
        }
        return (passed, answered)
    }
    
    fileprivate func calculate_Duration() -> String {
        var result = ""
        if let info = ScreeningDataManager.instance.currentInfo() {
            print(info)
            if let removedCategory = info.removed_categories_id {
                for category in removedCategory {
                    result = Database.instance.getDeselectedCategoriesTitle(id: category)
                    print(category)
                }
            }
        }
        print(result)
        return result
    }
    
    fileprivate func getExcludedCategoryName() -> String {
        
        var result = ""
        if let info = ScreeningDataManager.instance.currentInfo() {
            print(info)
            if let removedCategory = info.removed_categories_id {
                for category in removedCategory {
                    result = Database.instance.getDeselectedCategoriesTitle(id: category)
                    print(category)
                }
            }
        }
        print(result)
        return result
    }
    
    fileprivate func getMostNotAnsweredByCategoryName() -> String {
        
        let overviews = Database.instance.overviewInfo
        
        var max = 0.0
        var result = ""
        
        for overview in overviews {
            let unanswered = Double(numOfNotAnsweredInCategory(category_id: overview.category_id))
            let total = Double(overview.num)
            
            if unanswered / total > max {
                max = unanswered / total
                result = overview.category_name
            }
        }
       return result
    }
    
    fileprivate func getNumberOfPromptShown() -> String {
        
        var num = 0
        
        if let numberOfPrompt = ScreeningDataManager.instance.currentInfo()?.num_of_prompt_shown {
            for (_, value) in numberOfPrompt {
                num += value
            }
        }
        
        return "\(num)"
    }

}
