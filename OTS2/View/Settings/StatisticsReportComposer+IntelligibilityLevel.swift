//
//  StatisticsReportComposer+IntelligibilityLevel.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/21/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation

//extension StatisticsReportComposer {
//
//    // Graph 11. Intelligibility Level Based on Age
//    func Graph11(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[11] else {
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
//            let age_string = each.ageYearString()
//
//            if dic[age_string] == nil {
//                dic[age_string] = [ScreeningData]()
//            }
//            dic[age_string]!.append(each)
//        }
//
//        
//        
//        var array = [(age: String, average: String)]()
//
//        for key in dic.keys {
//
//            var sum = 0
//            var count = 0
//
//            for each in dic[key]! {
//                let intelligibility = Int(truncating: each.intelligibility)
//                if 1 <= intelligibility && intelligibility <= 10 {
//                    sum += intelligibility
//                    count += 1
//                }
//            }
//
//            var average = "0"
//            if count != 0 {
//                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
//                array.append((key, average))
//            } else {
//                array.append((key, "0"))
//            }
//        }
//        
//        array.sort(by: {$0.age < $1.age})
//        
//        let keys = array.map{ $0.age }
//        let nums = array.map{ $0.average }
//
//        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_11", labels: keys, series: nums)
//    }
//
//
//    // Graph 12. Intelligibility Level Based on Native Language
//    func Graph12(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[12] else {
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
//            let native_language = each.native_language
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
//                let intelligibility = Int(truncating: each.intelligibility)
//                if 1 <= intelligibility && intelligibility <= 10 {
//                    sum += intelligibility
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
//        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_12", labels: keys, series: nums)
//    }
//
//
//
//
//
//
//    // Graph 13. Problem Solving Level Based on Native Language
//    func Graph13(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[13] else {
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
//        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_13", labels: keys, series: nums)
//    }
//
//
//    // Graph 14. Comprehension Level Based on Native Language
//    func Graph14(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[14] else {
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
//            let native_language = each.native_language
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
//        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_14", labels: keys, series: nums)
//    }
//
//    
//    // Graph 18. Problem Solving Level Based on Gender
//    func Graph18(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[18] else {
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
//        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_18", labels: keys, series: nums)
//    }
//
//
//    // Graph 19. Comprehension Level Based on Gender
//    func Graph19(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[19] else {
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
//            let native_language = each.gender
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
//        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_19", labels: keys, series: nums)
//    }
//
//
//    
//    
//    // Graph 20. Problem Solving Level Based on Age
//    func Graph20(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[20] else {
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
//            let age_string = each.ageYearString()
//
//            if dic[age_string] == nil {
//                dic[age_string] = [ScreeningData]()
//            }
//            dic[age_string]!.append(each)
//        }
//        
//        
//        
//        var array = [(age: String, average: String)]()
//        
//        for key in dic.keys {
//            
//            var sum = 0
//            var count = 0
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
//                array.append((key, average))
//            } else {
//                array.append((key, "0"))
//            }
//        }
//        
//        array.sort(by: {$0.age < $1.age})
//        
//        let keys = array.map{ $0.age }
//        let nums = array.map{ $0.average }
//
//
//        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_20", labels: keys, series: nums)
//    }
//
//
//    // Graph 21. Comprehension Level Based on Age
//    func Graph21(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[21] else {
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
//            let native_language = each.ageYearString()
//
//            if dic[native_language] == nil {
//                dic[native_language] = [ScreeningData]()
//            }
//            dic[native_language]!.append(each)
//        }
//
//        
//        
//        var array = [(age: String, average: String)]()
//        
//        for key in dic.keys {
//            
//            var sum = 0
//            var count = 0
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
//                array.append((key, average))
//            } else {
//                array.append((key, "0"))
//            }
//        }
//        
//        array.sort(by: {$0.age < $1.age})
//        
//        let keys = array.map{ $0.age }
//        let nums = array.map{ $0.average }
//
//        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_21", labels: keys, series: nums)
//    }
//    
//    
//    // Graph 27. Intelligibility Level Based on Gender
//    func Graph27(model: StatisticsReportModel) -> String {
//        
//        let omit = "<p>Not generated.</p><br />"
//        
//        guard let value = model.graph_generation[27] else {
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
//            let native_language = each.gender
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
//                let intelligibility = Int(truncating: each.intelligibility)
//                if 1 <= intelligibility && intelligibility <= 10 {
//                    sum += intelligibility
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
//        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_27", labels: keys, series: nums)
//    }
//
//}
