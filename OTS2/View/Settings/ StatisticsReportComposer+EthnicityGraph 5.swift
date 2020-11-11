//
//   StatisticsReportComposer+EthnicityGraph.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/21/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation


//extension StatisticsReportComposer {
//    // Graph 15. Intelligibility Level Based on Ethnicity
//    func Graph15(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[15] else {
//            return omit
//        }
//
//        if value == false {
//            return omit
//        }
//        
//        var dic = Dictionary<String, [ScreeningData]>()
//        
//        for each in getData(model: model) {
//            
//            if let native_language = each.enthnicity {
//                
//                if dic[native_language] == nil {
//                    dic[native_language] = [ScreeningData]()
//                }
//                dic[native_language]!.append(each)
//            }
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
//                if let intelligibility = each.intelligibility {
//                    if 1 < intelligibility && intelligibility < 10 {
//                        sum += Int(intelligibility)
//                        count += 1
//                    }
//                }
//            }
//            var average = "0"
//            if count != 0 {
//                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
//                nums.append(String(average))
//            } else {
//                nums.append("0")
//            }
//        }
//
//
//        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_15", labels: keys, series: nums)
//    }
//
//
//
//
//
//
//    // Graph 16. Problem Solving Level Based on Ethnicity
//    func Graph16(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[16] else {
//            return omit
//        }
//
//        if value == false {
//            return omit
//        }
//        
//        var dic = Dictionary<String, [ScreeningData]>()
//        
//        for each in getData(model: model) {
//            
//            if let age_string = each.enthnicity {
//                
//                if dic[age_string] == nil {
//                    dic[age_string] = [ScreeningData]()
//                }
//                dic[age_string]!.append(each)
//            }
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
//                let problem_solving = Int(truncating: each.problem_solving)
//                if 1 <= problem_solving && problem_solving <= 10 {
//                    sum += problem_solving
//                    count += 1
//                }
//            }
//
//            var average = "0"
//            if count != 0 {
//                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
//                nums.append(String(average))
//            } else {
//                nums.append("0")
//            }
//        }
//
//
//        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_16", labels: keys, series: nums)
//    }
//
//
//    // Graph 17. Comprehension Level Based on Ethnicity
//    func Graph17(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[17] else {
//            return omit
//        }
//
//        if value == false {
//            return omit
//        }
//
//        var dic = Dictionary<String, [ScreeningData]>()
//
//        for each in getData(model: model) {
//
//            let native_language = each.enthnicity
//
//            if dic[native_language] == nil {
//                dic[native_language] = [ScreeningData]()
//            }
//            dic[native_language]!.append(each)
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
//                let comprehension = Int(truncating: each.comprehension)
//                if 1 <= comprehension && comprehension <= 10 {
//                    sum += comprehension
//                    count += 1
//                }
//            }
//
//            var average = "0"
//            if count != 0 {
//                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
//                nums.append(String(average))
//            } else {
//                nums.append("0")
//            }
//        }
//
//
//        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_17", labels: keys, series: nums)
//    }
//
//}
