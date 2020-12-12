//
//  ResultVC + Rating.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/26/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

extension ResultViewController {
    
    func updateIntelligibilityText() {
        scrollView.analysis_Label.text = generateReview()
    }
    
    func generateName(firstname: String, lastname: String) -> String {
        
        let name: String
        
        if firstname.isEmpty && lastname.isEmpty {
            name = "The child"
        } else if firstname.isEmpty {
            name = lastname
        } else if lastname.isEmpty {
            name = lastname
        } else {
            name = firstname + " " + lastname
        }
        
        return name
    }
    
    func judge(value: Int) -> String {
        
        let poor: Range<Int> = 1 ..< 4
        let fair: Range<Int> = 0 ..< 6
        let good: Range<Int> = 6 ..< 9
        let excellent: Range<Int> = 9 ..< 11
        
        switch value {
        case 0:
            return "was not rated"

        case poor:
            return "was rated as poor"

        case fair:
            return "was rated as fair"

        case good:
            return "was rated as good"

        case excellent:
            return "was rated as excellent"

        default:
            return "was rated as excellent"
        }
    }
    
    func showIntelligibilityAtFirstTime() {
        
        if let info = ScreeningDataManager.instance.currentInfo() {
            if info.comprehension == -1 || info.problem_solving == -1 || info.intelligibility == -1 {
                
                // initialize the slider control location on slider bar
                info.comprehension = 5
                info.problem_solving = 5
                info.intelligibility = 5

                showIntelligibility()
            }
        }
    }
    
    func showIntelligibility() {

        let storyboard = UIStoryboard(name: "Result", bundle: nil)
        guard let intelligibilityViewController = storyboard.instantiateViewController(withIdentifier: "IntelligibilityVC") as? IntelligibilityVC else { return }
        intelligibilityViewController.modalPresentationStyle = .formSheet
        intelligibilityViewController.parent_ = self
        present(intelligibilityViewController, animated: true, completion: nil)
    }
    
    func generateReview() -> String {
        
        var string = ""
        
        if let info = ScreeningDataManager.instance.currentInfo() {
            let dateFormatter = DateFormatter()
            dateFormatter.dateStyle = .full
            dateFormatter.timeStyle = .none
            
            let name = generateName(firstname: info.family_name, lastname: info.family_name)
            let age = info.age_string().replacingOccurrences(of: ".", with: "")
            let date = dateFormatter.string(from: info.screening_date)
            var gender = info.gender.lowercased()
            
            let datasource = TableDataSourceOfResult()
            let totalScore = datasource.totalScore()
            let percentage = datasource.calculateTotalPercentage()
            
            let comprehension = judge(value: info.comprehension.intValue)
            let problemSolving = judge(value: info.problem_solving.intValue)
            let intelligibility = judge(value: info.intelligibility.intValue)
            
            var firstGenderProunoun = ""
            var secondGenderProunoun = ""
            var introString = ""
            
            if (gender == "other") {
                firstGenderProunoun = "Their"
                secondGenderProunoun = "They"
                introString += "\(name) is \(age) and"
                gender = ""
            } else if (gender == "male") {
                firstGenderProunoun = "His"
                secondGenderProunoun = "He"
                introString = "\(name) is a \(age) \(gender), who"
            } else {
                firstGenderProunoun = "Her"
                secondGenderProunoun = "She"
                introString = "\(name) is a \(age) \(gender), who"
            }
            
            if totalScore.answered == 0 {
                string = "\(introString) was seen for evaluation of language, grammar, and speech production on \(date). \(firstGenderProunoun) comprehension \(comprehension). \(firstGenderProunoun) problem solving abilitity \(problemSolving). \(firstGenderProunoun) intelligibility \(intelligibility)."
            } else {
                string = "\(introString) was seen for evaluation of language, grammar, and speech production on \(date). \(secondGenderProunoun) scored \(totalScore.passed)/\(totalScore.answered) indicating that \(percentage) of the test were answered correctly. \(firstGenderProunoun) comprehension \(comprehension). \(firstGenderProunoun) problem solving abilitity \(problemSolving). \(firstGenderProunoun) intelligibility \(intelligibility)."
            }
            
            var ex = ""
            if info.articulation_question_excluded == true {
                if info.grammatical_question_excluded == true {
                    // articulation & grammar excluded.
                    ex = "Comprehension type questions were included in this screening and Grammatical and Articulation type questions were not included."
                } else {
                    // articulation excluded.
                    ex = "Comprehension and Grammatical type questions were included but Articulation type questions were not included in this screening."
                }
            } else {
               
                if info.articulation_question_only == true {
                    ex = "Only Articulation questions were included in this screening."
                } else {
                    
                    if info.grammatical_question_excluded == true {
                      
                        ex = "Comprehension and Articulation type questions were included in this screening and Grammatical type questions were not included."
                    } else {
                        ex = "Comprehension, Grammatical, and Articulation type questions were included in this screening."
                    }
                }
            }
            
            if !ex.isEmpty {
                string += " "
                string += ex
            }
        }
        
        return string
    }
}
