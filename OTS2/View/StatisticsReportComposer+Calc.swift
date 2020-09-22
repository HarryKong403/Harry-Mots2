//
//  StatisticsReportComposer+Calc.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/20/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation


extension StatisticsReportComposer {
    
    internal func categories(model: StatisticsReportModel) -> String {
        
        var generator_settings = ""
        
        generator_settings += "<tr>\n"
        generator_settings += "<td>Included Question Categories</td>\n"
        generator_settings += "<td><ui>\n"
        
        if model.include_receptive_expressive_language == true {
            generator_settings += "<li>Receptive and Expressive Language Questions</li>\n"
        }
        
        if model.include_grammatical_question == true {
            generator_settings += "<li>Grammatical Questions</li>\n"
        }
        
        if model.include_articulation == true {
            generator_settings += "<li>Articulation Questions</li>\n"
        }
        
        generator_settings += "</ui>\n"
        generator_settings += "</tr>\n"

        return generator_settings
    }
    
    internal func span(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Time Span</td>\n"
        generator_settings += "<td>\(model.span)</td>\n"
        generator_settings += "</tr>\n"

        return generator_settings
    }
    
    internal func period(model: StatisticsReportModel) -> String {
        
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Time Period</td>\n"
        if model.search_all_time_period == true {
            generator_settings += "<td>All periods</td>\n"
        } else {
            let f = DateFormatter()
            f.dateStyle = .medium
            f.timeStyle = .none

            let begin = f.string(from: model.begin_time_period as Date)
            let end = f.string(from: model.end_time_period as Date)
            generator_settings += "<td>Between \(begin) and \(end)</td>"
        }
        generator_settings += "</tr>\n"


        return generator_settings
    }
    
    internal func dayOfTheWeek(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Included day(s) of the week</td>\n"
        if model.include_days.isEmpty {
            generator_settings += "None."
        } else {
            var day_of_week = [String]()
            if model.include_days.contains(WeekDay.sunday) {
                day_of_week.append("Sunday")
            }
            if model.include_days.contains(WeekDay.monday) {
                day_of_week.append("Monday")
            }
            if model.include_days.contains(WeekDay.tuesday) {
                day_of_week.append("Tuesday")
            }
            if model.include_days.contains(WeekDay.wednesday) {
                day_of_week.append("Wednesday")
            }
            if model.include_days.contains(WeekDay.thursday) {
                day_of_week.append("Thursday")
            }
            if model.include_days.contains(WeekDay.friday) {
                day_of_week.append("Friday")
            }
            if model.include_days.contains(WeekDay.saturday) {
                day_of_week.append("Saturday")
            }

            generator_settings += "<td><ui><li>\(day_of_week.joined(separator: "</li>\n<li>"))</li></ui></td>"

        }
        generator_settings += "</tr>\n"

        return generator_settings
    }
    
    internal func studentName(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Target student name(s)</td>\n"


        if model.search_all_name == true {
            generator_settings += "<td>All students</td>\n"
        } else {
            let names = model.names.map {$0.firstname + " " + $0.lastname}

            generator_settings += "<td><ui><li>\(names.joined(separator: "</li>\n<li>"))</li></ui></td>"
            generator_settings += "</tr>\n"
        }

        return generator_settings
    }
    
    internal func clinicianName(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Target clinician name(s)</td>\n"

        if model.search_all_clinicians_names == true {
            generator_settings += "<td>All clinicians</td>\n"
        } else {
            generator_settings += "<td><ui><li>\(model.clinician_names.joined(separator: "</li>\n<li>"))</li></ui></td>"
            generator_settings += "</tr>\n"
        }

        return generator_settings
    }
    
    internal func teacherName(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Target clinician name(s)</td>\n"


        if model.search_all_teacher_names == true {
            generator_settings += "<td>All teachers</td>\n"
        } else {
            generator_settings += "<td><ui><li>\(model.teacher_names.joined(separator: "</li>\n<li>"))</li></ui></td>"
            generator_settings += "</tr>\n"
        }

        return generator_settings
    }
    
    internal func age(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Age Range</td>\n"
        if model.search_all_date_of_birth == true {
            generator_settings += "<td>Whole range</td>\n"
        } else {
            let f = DateFormatter()
            f.dateStyle = .medium
            f.timeStyle = .none

            let begin = f.string(from: model.begin_of_birth_date as Date)
            let end = f.string(from: model.end_of_birth_date as Date)
            generator_settings += "<td>Between \(begin) and \(end)</td>"
        }
        generator_settings += "</tr>\n"


        return generator_settings
    }
    
    internal func schoolYear(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Target grade(s)</td>\n"


        if model.search_all_grades == true {
            generator_settings += "<td>All grade(s)</td>\n"
        } else {
            generator_settings += "<td><ui><li>\(model.grades.joined(separator: "</li>\n<li>"))</li></ui></td>"
            generator_settings += "</tr>\n"
        }

        return generator_settings
    }
    
    internal func criteria(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Pass Criteria</td>\n"


        generator_settings += "<td>\(Int(PassPercentageValue().value))%</td>\n"

        return generator_settings
    }
    
    internal func race(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Ethnicity</td>\n"

        if model.search_all_ethnicities == true {
            generator_settings += "<td>All ethnicity(ies)</td>\n"
        } else {
            generator_settings += "<td><ui><li>\(model.ethnicities.joined(separator: "</li>\n<li>"))</li></ui></td>"
            generator_settings += "</tr>\n"
        }

        return generator_settings
    }
    
    internal func language(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Language</td>\n"

        if model.search_all_native_language == true {
            generator_settings += "<td>All language(s)</td>\n"
        } else {
            generator_settings += "<td><ui><li>\(model.native_languages.joined(separator: "</li>\n<li>"))</li></ui></td>"
            generator_settings += "</tr>\n"
        }

        return generator_settings
    }
    
    internal func gender(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Gender</td>\n"

        var genderArray = Array<String>()

        if model.include_male == true {
            genderArray.append("Male")
        }
        if model.include_female == true {
            genderArray.append("Female")
        }
        if model.include_other == true {
            genderArray.append("Other")
        }


        generator_settings += "<td><ui><li>\(genderArray.joined(separator: "</li>\n<li>"))</li></ui></td>"
        generator_settings += "</tr>\n"

        return generator_settings
    }
    
    internal func numberOfRecords(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Number of selected record(s)</td>\n"


        generator_settings += "<td>\(getData(model: model).count)</td>\n"

        return generator_settings
    }
    
    internal func numberOfQuestions(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Maximum number of questions</td>\n"

        Database.instance.loadAllQuestions()
        let count = Database.instance.rspQuestions.count + Database.instance.grammarticalQuestions.count + Database.instance.articulationQuestions.count

        generator_settings += "<td>\(count)</td>\n"

        return generator_settings
    }
    
    internal func minimumCorrectAnswerRate(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Lowest Result</td>\n"

        let minimum = getData(model: model)
            .compactMap {$0.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation)}
            .reduce(999) { min($0, $1) }

        if minimum <= 1.0 {
            generator_settings += "<td>\(NSString(format: "%.1f", minimum * 100)) % passed</td>\n"
        } else {
            generator_settings += "<td>No data</td>\n"
        }

        return generator_settings
    }
    
    internal func highestCorrectAnswerRate(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Highest Result</td>\n"

        let maximum = getData(model: model)
            .compactMap {$0.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation)}
            .reduce(-1) { max($0, $1) }

        if maximum >= 0 {
            generator_settings += "<td>\(NSString(format: "%.1f", maximum * 100)) % passed</td>\n"
        } else {
            generator_settings += "<td>No data</td>\n"
        }


        return generator_settings
    }
    
    internal func percentageOfChildrenWhoExceedTheStandard(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Percentage of children that passed the screening based on pass criteria</td>\n"


        let total = getData(model: model)
            .compactMap {$0.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation)}

        if total.count != 0 {
            let passed = total.filter { PassPercentageValue().value < Int($0 * 100) }
            let percentage = Double(passed.count) / Double(total.count)
            generator_settings += "<td>\(NSString(format: "%.1f", percentage * 100)) %</td>\n"
        } else {
            generator_settings += "<td>No data</td>\n"
        }


        return generator_settings
    }
    
    internal func averageValue(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Average</td>\n"

        let total = getData(model: model)
            .compactMap {$0.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation)}
            .map { $0 * 100 }
        let sum = total.reduce(0, +)


        if total.count != 0 {
            let percentage = Double(sum) / Double(total.count)
            generator_settings += "<td>\(NSString(format: "%.1f", percentage)) %</td>\n"
        } else {
            generator_settings += "<td>No data</td>\n"
        }


        return generator_settings
    }
    
    internal func median(model: StatisticsReportModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Median</td>\n"

        let data = getData(model: model)

        let scores = data.compactMap({(value: ScreeningData) -> Double? in value.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation)
        }).map { $0 * 100 }.sorted()

        if scores.count != 0 {
            let index = Int(Double(scores.count) / 2.0)

            generator_settings += "<td>\(NSString(format: "%.1f", scores[index])) %</td>\n"
        } else {
            generator_settings += "<td>No data</td>\n"
        }


        return generator_settings
    }

}
