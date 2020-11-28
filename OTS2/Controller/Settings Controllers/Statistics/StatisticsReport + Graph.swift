//
//  StatisticsReport + Graph.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/25/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import SwiftUI
import WebKit
import Combine

extension StatisticsReportComposer {
    
    
    func Graph1(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[0]
         

        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {
            if each.room.isEmpty {
                if dic["Unknown Location"] == nil {
                    dic["Unknown Location"] = [ScreeningData]()
                }
                dic["Unknown Location"]!.append(each)
            } else {
                if dic[each.room] == nil {
                    dic[each.room] = [ScreeningData]()
                }
                dic[each.room]!.append(each)
            }
        }

        var keys = [String]()
        var nums = [String]()


        for key in dic.keys {
            keys.append(key)
            nums.append(String(dic[key]!.count))
        }

        return NV3DGraph(name: "Num of screenings", div_name: "Location_num_students", labels: keys, series: nums, percentage: false)
    }

    func Graph2(model: StatisticsReportViewModel) -> String {
        
        let omit = "<p>Not generated.</p><br />"
        
        let value = model.graphList[1]
        
        if value == false {
            return omit
        }
        
        
        var dic = Dictionary<String, [ScreeningData]>()
        
        for each in getData(model: model) {
            if each.room.isEmpty {
                if dic["Unknown Location"] == nil {
                    dic["Unknown Location"] = [ScreeningData]()
                }
                dic["Unknown Location"]!.append(each)
            } else {
                if dic[each.room] == nil {
                    dic[each.room] = [ScreeningData]()
                }
                dic[each.room]!.append(each)
            }
        }
        
        var keys = [String]()
        var nums = [String]()
        
        
        for key in dic.keys {
            
            keys.append(key)
            
            var sum = 0.0
            var count = 0
            
            for each in dic[key]! {
                if let accuracy = each.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation) {
                    sum += accuracy
                    count += 1
                }
            }
            
            if count != 0 {
                let average = NSString(format: "%.1f", sum / Double(count))
                nums.append(String(average))
            } else {
                nums.append("0")
            }
            
        }
        
        return NV3DGraph(name: "Average score", div_name: "Location_avg", labels: keys, series: nums, percentage: true)
    }
    



    func Graph3(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[2]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {
            if each.grade.isEmpty {
                if dic["Unknown Grade"] == nil {
                    dic["Unknown Grade"] = [ScreeningData]()
                }
                dic["Unknown Grade"]!.append(each)
            } else {
                if dic[each.grade] == nil {
                    dic[each.grade] = [ScreeningData]()
                }
                dic[each.grade]!.append(each)
            }
        }

        var labels = [String]()
        var nums = [String]()


        for key in dic.keys {
            labels.append(key)
            nums.append(String(dic[key]!.count))
        }

        return NV3DGraph(name: "Num of screenings", div_name: "Grade_num_students", labels: labels, series: nums, percentage: false)
    }

    func Graph4(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[3]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {
            if each.grade.isEmpty {
                if dic["Unknown Grade"] == nil {
                    dic["Unknown Grade"] = [ScreeningData]()
                }
                dic["Unknown Grade"]!.append(each)
            } else {
                if dic[each.grade] == nil {
                    dic[each.grade] = [ScreeningData]()
                }
                dic[each.grade]!.append(each)
            }
        }

        var keys = [String]()
        var nums = [String]()


        for key in dic.keys {

            var sum = 0.0
            var count = 0

            keys.append(key)

            for each in dic[key]! {
                if let accuracy = each.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation) {
                    sum += accuracy
                    count += 1
                }
            }

            if count != 0 {
                let average = NSString(format: "%.1f", sum / Double(count))
                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }


        return NV3DGraph(name: "Average score", div_name: "Grade_accuracy", labels: keys, series: nums, percentage: true)
    }

    func Graph5(model: StatisticsReportViewModel) -> String {
        
        let omit = "<p>Not generated.</p><br />"
        
        let value = model.graphList[4]
        
        if value == false {
            return omit
        }
        
        var dic = Dictionary<String, (sum: Double, count: Int, accuracy: Double)>()
        Database.instance.loadAllQuestions()
        let questions = Database.instance.rspQuestions + Database.instance.grammarticalQuestions + Database.instance.articulationQuestions
        
        // category_id -> Category Name Table
        var categoryNameTable = Dictionary<Int, String>()
        for question in questions {
            categoryNameTable[question.category_id] = question.category_name
        }

        for each in self.getData(model: model) {
            
            each.updateAccuracyForCategoryIfNeeded()
            
            categoryNameTable.keys.forEach{
                if let accuracy = each.accuracy_for_category[$0], let category_name = categoryNameTable[$0]
                {
                    if dic[category_name] == nil
                    {
                        // 初めての追加
                        var tuple:(sum: Double, count: Int, accuracy: Double)
                        tuple.sum = accuracy
                        tuple.count = 1
                        tuple.accuracy = accuracy
                        
                        dic[category_name] = tuple
                    }
                    else
                    {
                        var tuple = dic[category_name]!
                        tuple.sum += accuracy
                        tuple.count += 1
                        tuple.accuracy = tuple.sum / Double(tuple.count)
                        dic[category_name] = tuple
                    }
                }
            }
        }
        
        var array = [(category_name: String, accuracy: Double)]()
        
        for (key, value) in dic {
            array.append((key, value.accuracy))
        }
        
        array.sort(by: {$0.accuracy > $1.accuracy})
        
        let labels = array.map { $0.category_name }
        //let series = array.map { String($0.accuracy) }
        let series = array.map {String(format: "%.1f", $0.accuracy)}
        
        return NV3DGraph(name: "Average score", div_name: "category_average", labels: labels, series: series, percentage: true)
    }

    func Graph8(model: StatisticsReportViewModel) -> String {

        let omit:String = "<p>Not generated.</p><br />"
        
        let value = model.graphList[7]
        
        if value == false {
            return omit
        }


        var dic:Dictionary<String, [ScreeningData]> = Dictionary<String, [ScreeningData]>()

        let f:DateFormatter = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .none
        
        for span in model.span {
            switch span {
            
            case "Daily":
                for each in getData(model: model) {
                    
                    let screeningDate = f.string(from: each.screening_date)
                    
                    if dic[screeningDate] == nil {
                        dic[screeningDate] = [ScreeningData]()
                    }
                    dic[screeningDate]!.append(each)
                }
                
                break
            case "Weekly":
                for each in getData(model: model) {
                    
                    let weekOfMonth = each.screening_date.weekOfMonth
                    let screeningDate: String!
                    
                    switch weekOfMonth {
                    case 0:
                        screeningDate = "0th week of " + ", \(each.screening_date.year)"
                    case 1:
                        screeningDate = "1st week of " + ", \(each.screening_date.year)"
                    case 2:
                        screeningDate = "2nd week of " + ", \(each.screening_date.year)"
                    case 3:
                        screeningDate = "3rd week of " + ", \(each.screening_date.year)"
                    case 4:
                        screeningDate = "4th week of " + ", \(each.screening_date.year)"
                    case 5:
                        screeningDate = "5th week of " + ", \(each.screening_date.year)"
                    default:
                        screeningDate = "6th week of " + ", \(each.screening_date.year)"
                    }
                    
                    if dic[screeningDate] == nil {
                        dic[screeningDate] = [ScreeningData]()
                    }
                    dic[screeningDate]!.append(each)
                }
                
            case "Monthly":
                
                for each in getData(model: model) {
                    
                    let screeningDate =  ", \(each.screening_date.year)"
                    
                    if dic[screeningDate] == nil {
                        dic[screeningDate] = [ScreeningData]()
                    }
                    dic[screeningDate]!.append(each)
                }
                
            case "Quarterly":
                for each in getData(model: model) {
                    
                    let month = each.screening_date.month
                    let screeningDate: String!
                    
                    if month == 1 || month == 2 || month == 3 {
                        screeningDate = "1Q of " + " \(each.screening_date.year)"
                    } else if month == 4 || month == 5 || month == 6 {
                        screeningDate = "2Q of " + " \(each.screening_date.year)"
                    } else if month == 7 || month == 8 || month == 9 {
                        screeningDate = "3Q of " + " \(each.screening_date.year)"
                    } else {
                        screeningDate = "4Q of " + " \(each.screening_date.year)"
                    }
                    
                    if dic[screeningDate] == nil {
                        dic[screeningDate] = [ScreeningData]()
                    }
                    dic[screeningDate]!.append(each)
                }
                
            case "Annual":
                
                for each in getData(model: model) {
                    
                    let screeningDate = "\(each.screening_date.year)"
                    
                    if dic[screeningDate] == nil {
                        dic[screeningDate] = [ScreeningData]()
                    }
                    dic[screeningDate]!.append(each)
                }
                
            default:
                break
            }
            
        }
        
        var array = [(stringDate: String, date: Date, records: Int)]()
        
        for (key, value) in dic {
            array.append((stringDate:key, date: value[0].screening_date, value.count))
        }
        
        array.sort(by: {$0.date < $1.date})
        
        var labels = [String]()
        var series = [String]()
        
        for each in array {
            labels.append(each.stringDate)
            series.append(String(each.records))
        }
        
        
        return NV3DGraph(name: "Num of records", div_name: "date_num_records", labels: labels, series: series, percentage: false)
    }

    func Graph6(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[5]
        
        if value == false {
            return omit
        }


        var dic = Dictionary<String, Int>()

        for each in getData(model: model) {

            let age_string = each.ageYearString()

            if dic[age_string] == nil {
                dic[age_string] = 1
            } else {
                dic[age_string]! += 1
            }
        }

        var array = [(age: String, num: Int)]()

        for (key, value) in dic {
            array.append((key, value))
        }

        array.sort(by: {$0.age > $1.age})

        var labels = [String]()
        var series = [String]()

        for each in array {
            labels.append(each.age)
            series.append(String(each.num))
        }

        return NV3DGraph(name: "Num of students", div_name: "age_num_children", labels: labels, series: series, percentage: false)
    }




    func Graph7(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[6]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let age_string = each.ageYearString()

            if dic[age_string] == nil {
                dic[age_string] = [ScreeningData]()
            }
            dic[age_string]!.append(each)
        }

        var keys = [String]()
        var nums = [String]()

        for key in dic.keys {

            var sum = 0.0
            var count = 0

            keys.append(key)

            for each in dic[key]! {
                if let accuracy = each.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation) {
                    sum += accuracy
                    count += 1
                }
            }

            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", sum / Double(count)) as String
                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }


        return NV3DGraph(name: "Average score", div_name: "age_avg", labels: keys, series: nums, percentage: true)
    }








    func Graph9(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[8]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, (sum: Int, count: Int)>()
        Database.instance.loadAllQuestions()
        let questions = Database.instance.rspQuestions + Database.instance.grammarticalQuestions + Database.instance.articulationQuestions

        // qid -> Category Name Table
        var categoryNameTable = Dictionary<Int, (category_id: Int, category_name: String)>()
        for question in questions {
            categoryNameTable[question.id] = (category_id: question.category_id, category_name: question.category_name)
        }

        for each in getData(model: model) {
            if let answer_set = each.answers as? Set<Answer>
            {
                guard !answer_set.isEmpty else
                {
                    continue
                }
                
                for answer in answer_set {
                    let question_id = answer.id as! Int
                    
                    if let category = categoryNameTable[question_id] {
                        if let elapsed_time = each.elapsed_time_dic[category.category_name] {
                            if dic[category.category_name] == nil {
                                dic[category.category_name] = (elapsed_time, 1)
                            } else {
                                var d = dic[category.category_name]!
                                d.sum += elapsed_time
                                d.count += 1
                                dic[category.category_name] = d
                            }
                        }
                    }
                }
            }
        }

        var array = [(category_name: String, average: Int)]()

        for (key, value) in dic {

            let average = Int(Double(value.sum) / Double(value.count))

            array.append((key, average))
        }

        array.sort(by: {$0.average > $1.average})

        var labels = [String]()
        var series = [String]()

        for each in array {
            labels.append(each.category_name)
            series.append(String(each.average))
        }

        return NV3DGraphTime(name: "Average time (H:M:S)", div_name: "Average_Completion_Time", labels: labels, series: series)

    }

    func Graph10(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[9]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let age_string = each.ageYearString()

            if dic[age_string] == nil {
                dic[age_string] = [ScreeningData]()
            }
            dic[age_string]!.append(each)
        }

        var keys = [String]()
        var nums = [String]()

        for key in dic.keys {

            var sum = 0
            var count = 0

            keys.append(key)

            for each in dic[key]! {

                var elapsed_time = 0

                for value in each.elapsed_time_dic.values {
                    elapsed_time += value
                }

                sum += Int(elapsed_time)
                count += 1
            }


            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", sum / Int(count)) as String
                nums.append(String(average))
//                average = String(Int(Double(sum) / Double(count)))
//                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }


        return NV3DGraphTime(name: "Average time (H:M:S)", div_name: "Average_Completion_Time_per_Age", labels: keys, series: nums)
    }

    // Graph 11. Intelligibility Level Based on Age
    func Graph11(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[10]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let age_string = each.ageYearString()

            if dic[age_string] == nil {
                dic[age_string] = [ScreeningData]()
            }
            dic[age_string]!.append(each)
        }

        
        
        var array = [(age: String, average: String)]()

        for key in dic.keys {

            var sum = 0
            var count = 0

            for each in dic[key]! {
                let intelligibility = each.intelligibility as! Int
                if 1 <= intelligibility && intelligibility <= 10 {
                    sum += intelligibility
                    count += 1
                }
            }

            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
                array.append((key, average))
            } else {
                array.append((key, "0"))
            }
        }
        
        array.sort(by: {$0.age < $1.age})
        
        let keys = array.map{ $0.age }
        let nums = array.map{ $0.average }

        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_11", labels: keys, series: nums)
    }


    // Graph 12. Intelligibility Level Based on Native Language
    func Graph12(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[11]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let native_language = each.native_language

            if dic[native_language] == nil {
                dic[native_language] = [ScreeningData]()
            }
            dic[native_language]!.append(each)
        }

        var keys = [String]()
        var nums = [String]()

        for key in dic.keys {

            var sum = 0
            var count = 0

            keys.append(key)

            for each in dic[key]! {
                let intelligibility = each.intelligibility as! Int
                if 1 <= intelligibility && intelligibility <= 10 {
                    sum += intelligibility
                    count += 1
                }
            }

            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }


        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_12", labels: keys, series: nums)
    }






    // Graph 13. Problem Solving Level Based on Native Language
    func Graph13(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[12]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let age_string = each.native_language

            if dic[age_string] == nil {
                dic[age_string] = [ScreeningData]()
            }
            dic[age_string]!.append(each)
        }

        var keys = [String]()
        var nums = [String]()

        for key in dic.keys {

            var sum = 0
            var count = 0

            keys.append(key)

            for each in dic[key]! {
                let problem_solving = each.problem_solving as! Int
                if 1 <= problem_solving && problem_solving <= 10 {
                    sum += problem_solving
                    count += 1
                }
            }

            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }


        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_13", labels: keys, series: nums)
    }


    // Graph 14. Comprehension Level Based on Native Language
    func Graph14(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[13]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let native_language = each.native_language

            if dic[native_language] == nil {
                dic[native_language] = [ScreeningData]()
            }
            dic[native_language]!.append(each)
        }

        var keys = [String]()
        var nums = [String]()

        for key in dic.keys {

            var sum = 0
            var count = 0

            keys.append(key)

            for each in dic[key]! {
                let comprehension = each.comprehension as! Int
                if 1 <= comprehension && comprehension <= 10 {
                    sum += comprehension
                    count += 1
                }
            }

            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }


        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_14", labels: keys, series: nums)
    }

    
    // Graph 18. Problem Solving Level Based on Gender
    func Graph18(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[17]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let age_string = each.gender

            if dic[age_string] == nil {
                dic[age_string] = [ScreeningData]()
            }
            dic[age_string]!.append(each)
        }

        var keys = [String]()
        var nums = [String]()

        for key in dic.keys {

            var sum = 0
            var count = 0

            keys.append(key)

            for each in dic[key]! {
                let problem_solving = each.problem_solving as! Int
                if 1 <= problem_solving && problem_solving <= 10 {
                    sum += problem_solving
                    count += 1
                }
            }

            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }


        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_18", labels: keys, series: nums)
    }


    // Graph 19. Comprehension Level Based on Gender
    func Graph19(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[18]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let native_language = each.gender

            if dic[native_language] == nil {
                dic[native_language] = [ScreeningData]()
            }
            dic[native_language]!.append(each)
        }

        var keys = [String]()
        var nums = [String]()

        for key in dic.keys {

            var sum = 0
            var count = 0

            keys.append(key)

            for each in dic[key]! {
                let comprehension = each.comprehension as! Int
                if 1 <= comprehension && comprehension <= 10 {
                    sum += comprehension
                    count += 1
                }
            }

            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }


        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_19", labels: keys, series: nums)
    }


    
    
    // Graph 20. Problem Solving Level Based on Age
    func Graph20(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[19]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let age_string = each.ageYearString()

            if dic[age_string] == nil {
                dic[age_string] = [ScreeningData]()
            }
            dic[age_string]!.append(each)
        }
        
        
        
        var array = [(age: String, average: String)]()
        
        for key in dic.keys {
            
            var sum = 0
            var count = 0
            
            for each in dic[key]! {
                let problem_solving = each.problem_solving as! Int
                if 1 <= problem_solving && problem_solving <= 10 {
                    sum += problem_solving
                    count += 1
                }
            }
            
            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
                array.append((key, average))
            } else {
                array.append((key, "0"))
            }
        }
        
        array.sort(by: {$0.age < $1.age})
        
        let keys = array.map{ $0.age }
        let nums = array.map{ $0.average }


        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_20", labels: keys, series: nums)
    }


    // Graph 21. Comprehension Level Based on Age
    func Graph21(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[20]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let native_language = each.ageYearString()

            if dic[native_language] == nil {
                dic[native_language] = [ScreeningData]()
            }
            dic[native_language]!.append(each)
        }

        
        
        var array = [(age: String, average: String)]()
        
        for key in dic.keys {
            
            var sum = 0
            var count = 0
            
            for each in dic[key]! {
                let comprehension = each.comprehension as! Int
                if 1 <= comprehension && comprehension <= 10 {
                    sum += comprehension
                    count += 1
                }
            }
            
            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
                array.append((key, average))
            } else {
                array.append((key, "0"))
            }
        }
        
        array.sort(by: {$0.age < $1.age})
        
        let keys = array.map{ $0.age }
        let nums = array.map{ $0.average }

        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_21", labels: keys, series: nums)
    }
    
    
    // Graph 27. Intelligibility Level Based on Gender
    func Graph27(model: StatisticsReportViewModel) -> String {
        
        let omit = "<p>Not generated.</p><br />"
        
        let value = model.graphList[26]
        
        if value == false {
            return omit
        }
        
        var dic = Dictionary<String, [ScreeningData]>()
        
        for each in getData(model: model) {
            
            let native_language = each.gender
            
            if dic[native_language] == nil {
                dic[native_language] = [ScreeningData]()
            }
            dic[native_language]!.append(each)
        }
        
        var keys = [String]()
        var nums = [String]()
        
        for key in dic.keys {
            
            var sum = 0
            var count = 0
            
            keys.append(key)
            
            for each in dic[key]! {
                let intelligibility = each.intelligibility as! Int
                if 1 <= intelligibility && intelligibility <= 10 {
                    sum += intelligibility
                    count += 1
                }
            }
            
            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }
        
        
        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_27", labels: keys, series: nums)
    }

    // Graph 15. Intelligibility Level Based on Ethnicity
    func Graph15(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[14]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let native_language = each.enthnicity

            if dic[native_language] == nil {
                dic[native_language] = [ScreeningData]()
            }
            dic[native_language]!.append(each)
        }

        var keys = [String]()
        var nums = [String]()

        for key in dic.keys {

            var sum = 0
            var count = 0

            keys.append(key)

            for each in dic[key]! {
                let intelligibility = each.intelligibility as! Int
                if 1 <= intelligibility && intelligibility <= 10 {
                    sum += intelligibility
                    count += 1
                }
            }

            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }


        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_15", labels: keys, series: nums)
    }






    // Graph 16. Problem Solving Level Based on Ethnicity
    func Graph16(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[15]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let age_string = each.enthnicity

            if dic[age_string] == nil {
                dic[age_string] = [ScreeningData]()
            }
            dic[age_string]!.append(each)
        }

        var keys = [String]()
        var nums = [String]()

        for key in dic.keys {

            var sum = 0
            var count = 0

            keys.append(key)

            for each in dic[key]! {
                let problem_solving = each.problem_solving as! Int
                if 1 <= problem_solving && problem_solving <= 10 {
                    sum += problem_solving
                    count += 1
                }
            }

            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }


        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_16", labels: keys, series: nums)
    }


    // Graph 17. Comprehension Level Based on Ethnicity
    func Graph17(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[16]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let native_language = each.enthnicity

            if dic[native_language] == nil {
                dic[native_language] = [ScreeningData]()
            }
            dic[native_language]!.append(each)
        }

        var keys = [String]()
        var nums = [String]()

        for key in dic.keys {

            var sum = 0
            var count = 0

            keys.append(key)

            for each in dic[key]! {
                let comprehension = each.comprehension as! Int
                if 1 <= comprehension && comprehension <= 10 {
                    sum += comprehension
                    count += 1
                }
            }

            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", Double(sum) / Double(count)) as String
                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }


        return NV3DGraphWithFloatingValue(name: "Average score", div_name: "Graph_17", labels: keys, series: nums)
    }

    
    func Graph22(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[21]
        
        if value == false {
            return omit
        }

        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let age_string = each.enthnicity

            if dic[age_string] == nil {
                dic[age_string] = [ScreeningData]()
            }
            dic[age_string]!.append(each)
        }

        var keys = [String]()
        var nums = [String]()

        for key in dic.keys {

            var sum = 0.0
            var count = 0

            keys.append(key)

            for each in dic[key]! {
                if let accuracy = each.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation) {
                    sum += accuracy
                    count += 1
                }
            }

            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", sum / Double(count)) as String
                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }


        return NV3DGraph(name: "Average score", div_name: "ethnicity_avg", labels: keys, series: nums, percentage: true)
    }


    // "Graph 23. Average Scores for Language",
    func Graph23(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[22]
        
        if value == false {
            return omit
        }


        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let age_string = each.native_language

            if dic[age_string] == nil {
                dic[age_string] = [ScreeningData]()
            }
            dic[age_string]!.append(each)
        }

        var keys = [String]()
        var nums = [String]()

        for key in dic.keys {

            var sum = 0.0
            var count = 0

            keys.append(key)

            for each in dic[key]! {
                if let accuracy = each.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation) {
                    sum += accuracy
                    count += 1
                }
            }

            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", sum / Double(count)) as String
                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }


        return NV3DGraph(name: "Average score", div_name: "lang_avg", labels: keys, series: nums, percentage: true)
    }


    // "Graph 24. Average Scores for Gender",
    func Graph24(model: StatisticsReportViewModel) -> String {

        let omit = "<p>Not generated.</p><br />"

        let value = model.graphList[23]
        
        if value == false {
            return omit
        }


        var dic = Dictionary<String, [ScreeningData]>()

        for each in getData(model: model) {

            let age_string = each.gender

            if dic[age_string] == nil {
                dic[age_string] = [ScreeningData]()
            }
            dic[age_string]!.append(each)
        }

        var keys = [String]()
        var nums = [String]()

        for key in dic.keys {

            var sum = 0.0
            var count = 0

            keys.append(key)

            for each in dic[key]! {
                if let accuracy = each.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation) {
                    sum += accuracy
                    count += 1
                }
            }

            var average = "0"
            if count != 0 {
                average = NSString(format: "%.1f", sum / Double(count)) as String
                nums.append(String(average))
            } else {
                nums.append("0")
            }
        }


        return NV3DGraph(name: "Average score", div_name: "gender_avg", labels: keys, series: nums, percentage: true)
    }


}






