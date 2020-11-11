//
//  StatisticsReportComposer+AgeGraph.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/21/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation

//extension StatisticsReportComposer {
//    func Graph6(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[6] else {
//            return omit
//        }
//
//        if value == false {
//            return omit
//        }
//
//
//        var dic = Dictionary<String, Int>()
//
//        for each in getData(model: model) {
//
//            let age_string = each.ageYearString()
//
//            if dic[age_string] == nil {
//                dic[age_string] = 1
//            } else {
//                dic[age_string]! += 1
//            }
//        }
//
//        var array = [(age: String, num: Int)]()
//
//        for (key, value) in dic {
//            array.append((key, value))
//        }
//
//        array.sort(by: {$0.age > $1.age})
//
//        var labels = [String]()
//        var series = [String]()
//
//        for each in array {
//            labels.append(each.age)
//            series.append(String(each.num))
//        }
//
//        return NV3DGraph(name: "Num of students", div_name: "age_num_children", labels: labels, series: series, percentage: false)
//    }
//
//
//
//
//    func Graph7(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[7] else {
//            return omit
//        }
//
//        if value == false {
//            return omit
//        }
//
//
//        var dic = Dictionary<String, [ScreeningData]>()
//
//        for each in getData(model: model) {
//
//            let age_string = each.ageYearString()
//
//            if dic[age_string] == nil {
//                dic[age_string] = [ScreeningData]()
//            }
//            dic[age_string]!.append(each)
//        }
//
//        var keys = [String]()
//        var nums = [String]()
//
//        for key in dic.keys {
//
//            var sum = 0.0
//            var count = 0
//
//            keys.append(key)
//
//            for each in dic[key]! {
//                if let accuracy = each.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation) {
//                    sum += accuracy
//                    count += 1
//                }
//            }
//
//            var average = "0"
//            if count != 0 {
//                average = NSString(format: "%.1f", sum / Double(count)) as String
//                nums.append(String(average))
//            } else {
//                nums.append("0")
//            }
//        }
//
//
//        return NV3DGraph(name: "Average score", div_name: "age_avg", labels: keys, series: nums, percentage: true)
//    }
//
//
//
//
//
//
//
//
//    func Graph9(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[9] else {
//            return omit
//        }
//
//        if value == false {
//            return omit
//        }
//
//
//        var dic = Dictionary<String, (sum: Int, count: Int)>()
//        Database.instance.loadAllQuestions()
//        let questions = Database.instance.rspQuestions + Database.instance.grammarticalQuestions + Database.instance.articulationQuestions
//
//        // qid -> Category Name Table
//        var categoryNameTable = Dictionary<Int, (category_id: Int, category_name: String)>()
//        for question in questions {
//            categoryNameTable[question.id] = (category_id: question.category_id, category_name: question.category_name)
//        }
//
//        for each in getData(model: model) {
//            if let answer_set = each.answers as? Set<Answer>
//            {
//                guard !answer_set.isEmpty else
//                {
//                    continue
//                }
//                
//                for answer in answer_set {
//                    let question_id = Int(truncating: answer.id)
//                    
//                    if let category = categoryNameTable[question_id] {
//                        if let elapsed_time = each.elapsed_time_dic[category.category_name] {
//                            if dic[category.category_name] == nil {
//                                dic[category.category_name] = (elapsed_time, 1)
//                            } else {
//                                var d = dic[category.category_name]!
//                                d.sum += elapsed_time
//                                d.count += 1
//                                dic[category.category_name] = d
//                            }
//                        }
//                    }
//                }
//            }
//        }
//
//        var array = [(category_name: String, average: Int)]()
//
//        for (key, value) in dic {
//
//            let average = Int(Double(value.sum) / Double(value.count))
//
//            array.append((key, average))
//        }
//
//        array.sort(by: {$0.average > $1.average})
//
//        var labels = [String]()
//        var series = [String]()
//
//        for each in array {
//            labels.append(each.category_name)
//            series.append(String(each.average))
//        }
//
//        return NV3DGraphTime(name: "Average time (H:M:S)", div_name: "Average_Completion_Time", labels: labels, series: series)
//
//    }
//
//    func Graph10(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[10] else {
//            return omit
//        }
//
//        if value == false {
//            return omit
//        }
//
//
//        var dic = Dictionary<String, [ScreeningData]>()
//
//        for each in getData(model: model) {
//
//            let age_string = each.ageYearString()
//
//            if dic[age_string] == nil {
//                dic[age_string] = [ScreeningData]()
//            }
//            dic[age_string]!.append(each)
//        }
//
//        var keys = [String]()
//        var nums = [String]()
//
//        for key in dic.keys {
//
//            var sum = 0
//            var count = 0
//
//            keys.append(key)
//
//            for each in dic[key]! {
//
//                var elapsed_time = 0
//
//                for value in each.elapsed_time_dic.values {
//                    elapsed_time += value
//                }
//
//                sum += Int(elapsed_time)
//                count += 1
//            }
//
//
//            var average = "0"
//            if count != 0 {
//                average = NSString(format: "%.1f", sum / Int(count)) as String
//                nums.append(String(average))
////                average = String(Int(Double(sum) / Double(count)))
////                nums.append(String(average))
//            } else {
//                nums.append("0")
//            }
//        }
//
//
//        return NV3DGraphTime(name: "Average time (H:M:S)", div_name: "Average_Completion_Time_per_Age", labels: keys, series: nums)
//    }
//
//}
