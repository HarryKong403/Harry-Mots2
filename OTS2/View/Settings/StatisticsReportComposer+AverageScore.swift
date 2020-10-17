//
//  StatisticsReportComposer+AverageScore.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/21/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation

//extension StatisticsReportComposer {
//
//    // 人種別平均点
//    // "Graph 22. Average Scores for Ethnicity",
//    func Graph22(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[22] else {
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
//            let age_string = each.enthnicity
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
//        return NV3DGraph(name: "Average score", div_name: "ethnicity_avg", labels: keys, series: nums, percentage: true)
//    }
//
//
//    // 母語別平均点
//    // "Graph 23. Average Scores for Language",
//    func Graph23(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[23] else {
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
//            let age_string = each.native_language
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
//        return NV3DGraph(name: "Average score", div_name: "lang_avg", labels: keys, series: nums, percentage: true)
//    }
//
//
//    // 母語別平均点
//    // "Graph 24. Average Scores for Gender",
//    func Graph24(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[24] else {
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
//            let age_string = each.gender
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
//        return NV3DGraph(name: "Average score", div_name: "gender_avg", labels: keys, series: nums, percentage: true)
//    }
//
//
//}
