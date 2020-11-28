//
//  HTMLGenerator.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/28/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import SwiftUI
import Combine

class HTMLGenerator: ObservableObject {
    
    static func HTML(html_name: String) -> String {
        var s = ""

        if let header = Bundle.main.path(forResource: html_name, ofType: "html") {
            s += (try! NSString(contentsOfFile: header, encoding: String.Encoding.utf8.rawValue)) as String

            let screening_information = screeningInfo()
            s = s.replacingOccurrences(of: "***Will be replaced with Screening Info***", with: screening_information, options: [], range: nil)

            let screening_summary = summary()
            s = s.replacingOccurrences(of: "***Will be replaced with Summary***", with: screening_summary, options: [], range: nil)

            let detailed_data = details()
            s = s.replacingOccurrences(of: "***Will be replaced with Details***", with: detailed_data, options: [], range: nil)
        }

        return s
    }


    static func screeningInfo() -> String {
        var s = ""

        let info = ScreeningDataManager.instance.currentInfo()!
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy/MM/dd HH:mm:ss"

        s += "<tr>"
        s += "<td>Screening Date</td>"
        s += "<td>\(formatter.string(from: info.screening_date))</td>"
        s += "</tr>"

        s += "<tr>"
        s += "<td>Child's Name</td>"
        s += "<td>\(info.student_name) \(info.family_name)</td>"
        s += "</tr>"

        s += "<tr>"
        s += "<td>Date of Birth</td>"
        formatter.dateFormat = "yyyy/MM/dd"
        s += "<td>\(formatter.string(from: info.date_of_birth))</td>"
        s += "</tr>"

        s += "<tr>"
        s += "<td>Age</td>"
        s += "<td>\(info.age_string())</td>"
        s += "</tr>"

        s += "<tr>"
        s += "<td>Clinician's Name</td>"
        s += "<td>\(info.specialist_name)</td>"
        s += "</tr>"

        s += "<tr>"
        s += "<td>Teacher's Name</td>"
        s += "<td>\(info.teachers_name)</td>"
        s += "</tr>"

        s += "<tr>"
        s += "<td>Screening Location</td>"
        s += "<td>\(info.room)</td>"
        s += "</tr>"

        s += "<tr>"
        s += "<td>Grade</td>"
        s += "<td>\(info.grade)</td>"
        s += "</tr>"

        s += "<tr>"
        s += "<td>Vision Test</td>"
        s += "<td>\(Auxiliary.twoYearCheck(date: info.vision_test_date, screeningDate: info.screening_date, age: info.age().year, result: info.vision_result))</td>"
        s += "</tr>"

        s += "<tr>"
        s += "<td>Hearing Test</td>"
        formatter.dateFormat = "yyyy/MM/dd"
        s += "<td>\(Auxiliary.twoYearCheck(date: info.hearing_test_date, screeningDate: info.screening_date, age: info.age().year, result: info.hearing_result))</td>"
        s += "</tr>"

        return s
    }



    static func summary() -> String {
        var s = ""

        let info = ScreeningDataManager.instance.currentInfo()!
        let overview = Database.instance.overviewInfo

        for each_category in overview {
            var second_column = ""

            if let accuracy = info.accuracy(categoryID: each_category.category_id) {
                second_column = NSString(format: "%.1f", accuracy * 100) as String + "% passed"
            } else {
                second_column = "Not answered yet."
            }

            s += "<tr>"
            s += "<td>\(each_category.category_name):</td>"
            s += "<td>\(second_column)</td>"
            s += "</tr>"
        }

        let x = TableDataSourceOfResult()


        s += "<tr>"
        s += "<td>Total score</td>"
        s += "<td><strong>\(x.calculateTotalScore())</strong></td>"
        s += "</tr>"

        s += "<tr>"
        s += "<td>Total percentage</td>"
        s += "<td><strong>\(x.calculateTotalPercentage())</strong></td>"
        s += "</tr>"

        let question_num = Database.instance.getQuestions().count
        s += "<tr>"
        s += "<td>Question not answered</td>"
        s += "<td>\(x.numOfNotAnsweredQuestion()) of \(question_num) questions unanswered.</td>"
        s += "</tr>"

        s += "<tr>"
        s += "<td>Duration</td>"
        s += "<td>\(x.calculate_Duration())</td>"
        s += "</tr>"

        s += "<tr>"
        s += "<td>Time limit</td>"
        if info.time_limit == 999 {
            s += "<td>Unlimited.</td>"
        } else {
            s += "<td>\(info.time_limit) minutes.</td>"
        }
        s += "</tr>"

        if !x.getMostNotAnsweredByCategoryName().isEmpty {
            s += "<tr>"
            s += "<td>Most not answered category</td>"
            s += "<td>\(x.getMostNotAnsweredByCategoryName())</td>"
            s += "</tr>"
        }

        s += "<tr>"
        s += "<td>Number of times that prompts are shown</td>"
        s += "<td>\(x.getNumberOfPromptShown())</td>"
        s += "</tr>"

        return s
    }


    static func details() -> String {
        var s = ""

        let questions = Database.instance.getQuestions()
        let info = ScreeningDataManager.instance.currentInfo()!

        for question in questions {
            var memo = ""
            var buttons = ""

            if let answer = info.find_answer_by_question_id(id: question.id) {
                memo = answer.memo

                // 何も選択されていなければタグを作らない
                if answer.button.count != 0 {
                    buttons += "<ul>"

                    for button in answer.button {
                        buttons += "<li>"
                        buttons += question.buttons[button - 1].description
                        buttons += "</li>"
                    }

                    buttons += "</ul>"
                }


                if answer.result == "Passed" {
                    s += "<tr bgcolor=\"#daeee4\">"
                }

                if answer.result == "Failed" {
                    s += "<tr bgcolor=\"#fdf4f1\">"
                }

                var question_label = ""
                if info.num_of_prompt_shown[question.id] != nil {
                    question_label += "(p)"
                }
                question_label += String(question.question)

                s += "<td>\(HTMLEscape(html: question_label))</td>"
                s += "<td>\(HTMLEscape(html: memo))</td>"
                s += "<td>\(buttons)</td>"
                s += "</tr>"
            }
        }

        return s
    }

    static func HTMLEscape(html: String) -> String {
        var escape = html
        escape = escape.replacingOccurrences(of: "<", with: "&lt;", options: [], range: nil)
        escape = escape.replacingOccurrences(of: ">", with: "&gt;", options: [], range: nil)
        escape = escape.replacingOccurrences(of: "&", with: "&amp;", options: [], range: nil)
        escape = escape.replacingOccurrences(of: "\"", with: "&quot;", options: [], range: nil)

        return escape
    }

    static func plural(count: Int, singular: String) -> String {
        if (count == 1) {
            return "\(count) \(singular)"
        } else {
            return "\(count) \(singular)s"
        }
    }

}
