//
//  StatisticsReportComposer+SpanGraph.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/21/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation


extension StatisticsReportComposer {

//    func Graph8(model: StatisticsReportModel) -> String {
//
//        let omit:String = "<p>Not generated.</p><br />"
//
//        guard let value:Bool = model.graph_generation[8] else {
//            return omit
//        }
//
//        if value == false {
//            return omit
//        }
//
//
//        var dic:Dictionary<String, [ScreeningData]> = Dictionary<String, [ScreeningData]>()
//
//        let f:DateFormatter = DateFormatter()
//        f.dateStyle = .medium
//        f.timeStyle = .none
//
//        switch model.span {
//        case "Daily":
//
//            for each in getData(model: model) {
//
//                let screeningDate = f.string(from: each.screening_date )
//
//                if dic[screeningDate] == nil {
//                    dic[screeningDate] = [ScreeningData]()
//                }
//                dic[screeningDate]!.append(each)
//            }
//
//            break
//        case "Weekly":
//
//            for each in getData(model: model) {
//
//                let weekOfMonth = each.screening_date.weekOfMonth
//                let screeningDate: String!
//
//                switch weekOfMonth {
//                case 0:
//                    screeningDate = "0th week of " + each.screening_date.monthName(ofStyle: .threeLetters) + ", \(each.screening_date.year)"
//                case 1:
//                    screeningDate = "1st week of " + each.screening_date.monthName(ofStyle: .threeLetters) + ", \(each.screening_date.year)"
//                case 2:
//                    screeningDate = "2nd week of " + each.screening_date.monthName(ofStyle: .threeLetters) + ", \(each.screening_date.year)"
//                case 3:
//                    screeningDate = "3rd week of " + each.screening_date.monthName(ofStyle: .threeLetters) + ", \(each.screening_date.year)"
//                case 4:
//                    screeningDate = "4th week of " + each.screening_date.monthName(ofStyle: .threeLetters) + ", \(each.screening_date.year)"
//                case 5:
//                    screeningDate = "5th week of " + each.screening_date.monthName(ofStyle: .threeLetters) + ", \(each.screening_date.year)"
//                default:
//                    screeningDate = "6th week of " + each.screening_date.monthName(ofStyle: .threeLetters) + ", \(each.screening_date.year)"
//                }
//
//                if dic[screeningDate] == nil {
//                    dic[screeningDate] = [ScreeningData]()
//                }
//                dic[screeningDate]!.append(each)
//            }
//
//        case "Monthly":
//
//            for each in getData(model: model) {
//
//                let screeningDate = each.screening_date.monthName(ofStyle: .threeLetters) + ", \(each.screening_date.year)"
//
//                if dic[screeningDate] == nil {
//                    dic[screeningDate] = [ScreeningData]()
//                }
//                dic[screeningDate]!.append(each)
//            }
//
//        case "Quarterly":
//            for each in getData(model: model) {
//
//                let month = each.screening_date.month
//                let screeningDate: String!
//
//                if month == 1 || month == 2 || month == 3 {
//                    screeningDate = "1Q of " + " \(each.screening_date.year)"
//                } else if month == 4 || month == 5 || month == 6 {
//                    screeningDate = "2Q of " + " \(each.screening_date.year)"
//                } else if month == 7 || month == 8 || month == 9 {
//                    screeningDate = "3Q of " + " \(each.screening_date.year)"
//                } else {
//                    screeningDate = "4Q of " + " \(each.screening_date.year)"
//                }
//
//                if dic[screeningDate] == nil {
//                    dic[screeningDate] = [ScreeningData]()
//                }
//                dic[screeningDate]!.append(each)
//            }
//
//        case "Annual":
//
//            for each in getData(model: model) {
//
//                let screeningDate = "\(each.screening_date.year)"
//
//                if dic[screeningDate] == nil {
//                    dic[screeningDate] = [ScreeningData]()
//                }
//                dic[screeningDate]!.append(each)
//            }
//
//        default:
//            break
//        }
//
//        var array = [(stringDate: String, date: Date, records: Int)]()
//
//        for (key, value) in dic {
//            array.append((stringDate:key, date: value[0].screening_date, value.count))
//        }
//
//        array.sort(by: {$0.date < $1.date})
//
//        var labels = [String]()
//        var series = [String]()
//
//        for each in array {
//            labels.append(each.stringDate)
//            series.append(String(each.records))
//        }
//
//
//        return NV3DGraph(name: "Num of records", div_name: "date_num_records", labels: labels, series: series, percentage: false)
//    }
//}
}
