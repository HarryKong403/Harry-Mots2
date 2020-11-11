//
//  StatisticsReportComposer+Numbers.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/21/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation

//extension StatisticsReportComposer
//{
//    // 言語人数
//    // "Graph 25. Number of Students per Native Language",
//    func Graph25(model: StatisticsReportModel) -> String {
//        
//        let omit = "<p>Not generated.</p><br />"
//        
//        guard let value = model.graph_generation[25] else {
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
//            if each.native_language.isEmpty {
//                if dic["Unknown Language"] == nil {
//                    dic["Unknown Language"] = [ScreeningData]()
//                }
//                dic["Unknown Language"]!.append(each)
//            } else {
//                if dic[each.native_language] == nil {
//                    dic[each.native_language] = [ScreeningData]()
//                }
//                dic[each.native_language]!.append(each)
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
//        return NV3DGraph(name: "Num of students", div_name: "Language_num_students", labels: keys, series: nums, percentage: false)
//    }
//
//    
//    // 人種人数
//    // "Graph 26. Number of Students per Ethnicity",
//    func Graph26(model: StatisticsReportModel) -> String {
//        
//        let omit = "<p>Not generated.</p><br />"
//        
//        guard let value = model.graph_generation[26] else {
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
//            if each.enthnicity.isEmpty {
//                if dic["Unknown Ethnicity"] == nil {
//                    dic["Unknown Ethnicity"] = [ScreeningData]()
//                }
//                dic["Unknown Ethnicity"]!.append(each)
//            } else {
//                if dic[each.enthnicity] == nil {
//                    dic[each.enthnicity] = [ScreeningData]()
//                }
//                dic[each.enthnicity]!.append(each)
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
//        return NV3DGraph(name: "Num of students", div_name: "Ethnicity_num_students", labels: keys, series: nums, percentage: false)
//    }
//    
//}
