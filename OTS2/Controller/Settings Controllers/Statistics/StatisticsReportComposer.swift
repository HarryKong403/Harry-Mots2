//
//  StatisticsReportComposer.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/22/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import SwiftUI
import WebKit
import Combine


final class StatisticsReportComposer: ObservableObject {
    
    var statisticsVM: StatisticsReportViewModel
    
    var pathToInvoiceHTMLTemplate = Bundle.main.path(forResource: "Statistics_Report", ofType: "html")
    var data: [ScreeningData]? = nil
    init() {
        self.statisticsVM = StatisticsReportViewModel()
    }

    func renderInVoice(model: StatisticsReportViewModel) -> String? {
        
        do {
             var HTMLContent = try String(contentsOfFile: pathToInvoiceHTMLTemplate ?? "")
            
            var generator_settings = ""
            generator_settings += category(model: model)
            generator_settings += span(model: model)
            generator_settings += allTimePeriod(model: model)
            generator_settings += weekDay(model: model)
            generator_settings += allName(model: model)
            generator_settings += clinicianName(model: model)
            generator_settings += allTeachersName(model: model)
            generator_settings += locations(model: model)
            generator_settings += grades(model: model)
            generator_settings += criteria(model: model)
            generator_settings += ethnicities(model: model)
            generator_settings += languages(model: model)
            generator_settings += gender(model: model)
            generator_settings += maxNumQuestions(model: model)
            generator_settings += accuracy(model: model)
            
            HTMLContent = HTMLContent.replacingOccurrences(of: "#GENERATOR_SETTINGS#", with: generator_settings)
            
            return HTMLContent
           
            
        } catch {
            print("Unable to open and use HTML template files.")
        }

        return nil
    }
}


extension StatisticsReportComposer {
    
  
    internal func category(model: StatisticsReportViewModel) -> String {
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
    
    internal func span(model: StatisticsReportViewModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Time Span</td>\n"
        generator_settings += "<td>\(model.span)</td>\n"
        generator_settings += "</tr>\n"

        return generator_settings
    }
    
    internal func allTimePeriod(model: StatisticsReportViewModel) -> String {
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
    
    internal func weekDay(model: StatisticsReportViewModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Included day(s) of the week</td>\n"
        if model.include_days.isEmpty {
            generator_settings += "None."
        } else {
            var day_of_week = [String]()
            if model.include_days.contains(WeekDaysPicker.sunday.rawValue) {
                day_of_week.append("Sunday")
            }
            if model.include_days.contains(WeekDaysPicker.monday.rawValue) {
                day_of_week.append("Monday")
            }
            if model.include_days.contains(WeekDaysPicker.tuesday.rawValue) {
                day_of_week.append("Tuesday")
            }
            if model.include_days.contains(WeekDaysPicker.wednesday.rawValue) {
                day_of_week.append("Wednesday")
            }
            if model.include_days.contains(WeekDaysPicker.thursday.rawValue) {
                day_of_week.append("Thursday")
            }
            if model.include_days.contains(WeekDaysPicker.friday.rawValue) {
                day_of_week.append("Friday")
            }
            if model.include_days.contains(WeekDaysPicker.saturday.rawValue) {
                day_of_week.append("Saturday")
            }

            generator_settings += "<td><ui><li>\(day_of_week.joined(separator: "</li>\n<li>"))</li></ui></td>"

        }
        generator_settings += "</tr>\n"

        return generator_settings
    }
    
    internal func allName(model: StatisticsReportViewModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Target student name(s)</td>\n"


        if model.search_all_name == true {
            generator_settings += "<td>All students</td>\n"
        } else {
            let names = model.names.map {$0}

            generator_settings += "<td><ui><li>\(names.joined(separator: "</li>\n<li>"))</li></ui></td>"
            generator_settings += "</tr>\n"
        }

        return generator_settings
    }
    
    internal func clinicianName(model: StatisticsReportViewModel) -> String {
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
    
    internal func allTeachersName(model: StatisticsReportViewModel) -> String {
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
    
    internal func locations(model: StatisticsReportViewModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Target location(s)</td>\n"


        if model.search_all_locations == true {
            generator_settings += "<td>All locations</td>\n"
        } else {
            generator_settings += "<td><ui><li>\(model.locations.joined(separator: "</li>\n<li>"))</li></ui></td>"
            generator_settings += "</tr>\n"
        }

        return generator_settings
    }
    
    internal func grades(model: StatisticsReportViewModel) -> String {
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

    internal func criteria(model: StatisticsReportViewModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Pass Criteria</td>\n"


        generator_settings += "<td>\(Int(PassPercentageValue().value))%</td>\n"

        return generator_settings
    }
    
    internal func ethnicities(model: StatisticsReportViewModel) -> String {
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
    
    internal func languages(model: StatisticsReportViewModel) -> String {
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
    
    internal func gender(model: StatisticsReportViewModel) -> String {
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
    
    internal func maxNumQuestions(model: StatisticsReportViewModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Maximum number of questions</td>\n"

        Database.instance.loadAllQuestions()
        let count = Database.instance.rspQuestions.count + Database.instance.grammarticalQuestions.count + Database.instance.articulationQuestions.count

        generator_settings += "<td>\(count)</td>\n"

        return generator_settings
    }
    
    internal func accuracy(model: StatisticsReportViewModel) -> String {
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

    // Helper
    func getData(model: StatisticsReportViewModel) -> [ScreeningData] {
        if let data = data {
            return data
        }
        data = model.getData()
        return data!
    }
}
