//
//  StatisticsReportComposer+Graph.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/21/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation

//extension StatisticsReportComposer {
//    func Graph1(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[1] else {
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
//            if each.room.isEmpty {
//                if dic["Unknown Location"] == nil {
//                    dic["Unknown Location"] = [ScreeningData]()
//                }
//                dic["Unknown Location"]!.append(each)
//            } else {
//                if dic[each.room] == nil {
//                    dic[each.room] = [ScreeningData]()
//                }
//                dic[each.room]!.append(each)
//            }
//        }
//
//        var keys = [String]()
//        var nums = [String]()
//
//
//        for key in dic.keys {
//            keys.append(key)
//            nums.append(String(dic[key]!.count))
//        }
//
//        return NV3DGraph(name: "Num of screenings", div_name: "Location_num_students", labels: keys, series: nums, percentage: false)
//    }
//
//    func Graph2(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[2] else {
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
//            if each.room.isEmpty {
//                if dic["Unknown Location"] == nil {
//                    dic["Unknown Location"] = [ScreeningData]()
//                }
//                dic["Unknown Location"]!.append(each)
//            } else {
//                if dic[each.room] == nil {
//                    dic[each.room] = [ScreeningData]()
//                }
//                dic[each.room]!.append(each)
//            }
//        }
//
//        var keys = [String]()
//        var nums = [String]()
//
//
//        for key in dic.keys {
//
//            keys.append(key)
//
//            var sum = 0.0
//            var count = 0
//
//            for each in dic[key]! {
//                if let accuracy = each.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation) {
//                    sum += accuracy
//                    count += 1
//                }
//            }
//
//            if count != 0 {
//                let average = NSString(format: "%.1f", sum / Double(count))
//                nums.append(String(average))
//            } else {
//                nums.append("0")
//            }
//
//        }
//
//
//        return NV3DGraph(name: "Average score", div_name: "Location_avg", labels: keys, series: nums, percentage: true)
//    }
//
//
//
//
//    func Graph3(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[3] else {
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
//            if each.grade.isEmpty {
//                if dic["Unknown Grade"] == nil {
//                    dic["Unknown Grade"] = [ScreeningData]()
//                }
//                dic["Unknown Grade"]!.append(each)
//            } else {
//                if dic[each.grade] == nil {
//                    dic[each.grade] = [ScreeningData]()
//                }
//                dic[each.grade]!.append(each)
//            }
//        }
//
//        var labels = [String]()
//        var nums = [String]()
//
//
//        for key in dic.keys {
//            labels.append(key)
//            nums.append(String(dic[key]!.count))
//        }
//
//        return NV3DGraph(name: "Num of screenings", div_name: "Grade_num_students", labels: labels, series: nums, percentage: false)
//    }
//
//    func Graph4(model: StatisticsReportModel) -> String {
//
//        let omit = "<p>Not generated.</p><br />"
//
//        guard let value = model.graph_generation[4] else {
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
//            if each.grade.isEmpty {
//                if dic["Unknown Grade"] == nil {
//                    dic["Unknown Grade"] = [ScreeningData]()
//                }
//                dic["Unknown Grade"]!.append(each)
//            } else {
//                if dic[each.grade] == nil {
//                    dic[each.grade] = [ScreeningData]()
//                }
//                dic[each.grade]!.append(each)
//            }
//        }
//
//        var keys = [String]()
//        var nums = [String]()
//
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
//            if count != 0 {
//                let average = NSString(format: "%.1f", sum / Double(count))
//                nums.append(String(average))
//            } else {
//                nums.append("0")
//            }
//        }
//
//
//        return NV3DGraph(name: "Average score", div_name: "Grade_accuracy", labels: keys, series: nums, percentage: true)
//    }
//     
//    func Graph5(model: StatisticsReportModel) -> String {
//        
//        let omit = "<p>Not generated.</p><br />"
//        
//        guard let value = model.graph_generation[5] else {
//            return omit
//        }
//        
//        if value == false {
//            return omit
//        }
//        
//        var dic = Dictionary<String, (sum: Double, count: Int, accuracy: Double)>()
//        Database.instance.loadAllQuestions()
//        let questions = Database.instance.rspQuestions + Database.instance.grammarticalQuestions + Database.instance.articulationQuestions
//        
//        // category_id -> Category Name Table
//        var categoryNameTable = Dictionary<Int, String>()
//        for question in questions {
//            categoryNameTable[question.category_id] = question.category_name
//        }
//
//        for each in self.getData(model: model) {
//            
//            each.updateAccuracyForCategoryIfNeeded()
//            
//            categoryNameTable.keys.forEach{
//                if let accuracy = each.accuracy_for_category[$0], let category_name = categoryNameTable[$0]
//                {
//                    if dic[category_name] == nil
//                    {
//                        // 初めての追加
//                        var tuple:(sum: Double, count: Int, accuracy: Double)
//                        tuple.sum = accuracy
//                        tuple.count = 1
//                        tuple.accuracy = accuracy
//                        
//                        dic[category_name] = tuple
//                    }
//                    else
//                    {
//                        var tuple = dic[category_name]!
//                        tuple.sum += accuracy
//                        tuple.count += 1
//                        tuple.accuracy = tuple.sum / Double(tuple.count)
//                        dic[category_name] = tuple
//                    }
//                }
//            }
//        }
//        
//        var array = [(category_name: String, accuracy: Double)]()
//        
//        for (key, value) in dic {
//            array.append((key, value.accuracy))
//        }
//        
//        array.sort(by: {$0.accuracy > $1.accuracy})
//        
//        let labels = array.map { $0.category_name }
//        //let series = array.map { String($0.accuracy) }
//        let series = array.map {String(format: "%.1f", $0.accuracy)}
//        
//        return NV3DGraph(name: "Average score", div_name: "category_average", labels: labels, series: series, percentage: true)
//    }
//
//}
