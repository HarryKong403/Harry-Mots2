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


final class StatisticsReportComposer:NSObject, ObservableObject {
    
    var statisticsVM: StatisticsReportViewModel
    
    var fetchRequest: FetchRequest<ScreeningData>
    var dataItems: FetchedResults<ScreeningData> { fetchRequest.wrappedValue }
//    @EnvironmentObject var statisticsVM: StatisticsReportViewModel
//    
//    init() {
//        fetchRequest = FetchRequest(
//            entity: ScreeningData.entity(),
//            sortDescriptors: [NSSortDescriptor(keyPath: \ScreeningData.screening_date, ascending: true)
//            ])
//    }
    
    var pathToInvoiceHTMLTemplate = Bundle.main.path(forResource: "Statistics_Report", ofType: "html")
    var data: [ScreeningData]? = nil
    override init() {
        self.statisticsVM = StatisticsReportViewModel()
        fetchRequest = FetchRequest(
            entity: ScreeningData.entity(),
            sortDescriptors: [NSSortDescriptor(keyPath: \ScreeningData.screening_date, ascending: true)
            ])
        super.init()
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
            
            var results = ""
            
            results += getGeneralData(model: model)
            results += maxNumQuestions(model: model)
            results += lowestResult(model: model)
            results += highestResult(model: model)
            results += percentage_Passed_Child(model: model)
            results += average(model: model)
            results += median(model: model)
            
            HTMLContent = HTMLContent.replacingOccurrences(of: "#GENERATOR_SETTINGS#", with: generator_settings)
            HTMLContent = HTMLContent.replacingOccurrences(of: "#RESULT#", with: results)
            
            
            GraphTitles.sort()
            let placeholder = GraphTitles.getPlaceholders()
            HTMLContent = HTMLContent.replacingOccurrences(of: "#Graphs#", with: placeholder)
            
            
            let functions = [
                1: self.Graph1,
                2: self.Graph2,
                3: self.Graph3,
                4: self.Graph4,
                5: self.Graph5,
                6: self.Graph6,
                7: self.Graph7,
                8: self.Graph8,
                9: self.Graph9,
                10: self.Graph10,
                11: self.Graph11,
                12: self.Graph12,
                13: self.Graph13,
                14: self.Graph14,
                15: self.Graph15,
                16: self.Graph16,
                17: self.Graph17,
                18: self.Graph18,
                19: self.Graph19,
                20: self.Graph20,
                21: self.Graph21,
                22: self.Graph22,
                23: self.Graph23,
                24: self.Graph24,
//                25: self.Graph25,
//                26: self.Graph26,
//                27: self.Graph27
           ]
            
            let graphArray = GraphTitles.getArray()
            
            graphArray.forEach {
                
                let graphTitleToBeShown = $0.key
                let value = GraphTitles.graphs[graphTitleToBeShown]!
                let functionNumber = GraphTitles.original[graphTitleToBeShown]!

                if let graphFunc = functions[functionNumber] {
                    let title = "<h3>Graph \(value) \(graphTitleToBeShown)</h3>\n"
                    let graph = graphFunc(model)
                    let g = title + graph
                    
                    HTMLContent = HTMLContent.replacingOccurrences(of: "#Graph \(value)#", with: g)
                }
            }
    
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
        generator_settings += "<td>\(model.span[model.selectedSpan])</td>\n"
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
            if model.include_days.contains(model.weekDayNames[0]) {
                day_of_week.append("Monday")
            }
            if model.include_days.contains(model.weekDayNames[1]) {
                day_of_week.append("Tuesday")
            }
            if model.include_days.contains(model.weekDayNames[2]) {
                day_of_week.append("Wednesday")
            }
            if model.include_days.contains(model.weekDayNames[3]) {
                day_of_week.append("Thursday")
            }
            if model.include_days.contains(model.weekDayNames[4]) {
                day_of_week.append("Friday")
            }
            if model.include_days.contains(model.weekDayNames[5]) {
                day_of_week.append("Saturday")
            }
            if model.include_days.contains(model.weekDayNames[6]) {
                day_of_week.append("Sunday")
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
            let names = model.getAllNameStudent().map {$0}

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
            generator_settings += "<td><ui><li>\(model.getSpecialistNames().joined(separator: "</li>\n<li>"))</li></ui></td>"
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
            generator_settings += "<td><ui><li>\(model.getTeacherNames().joined(separator: "</li>\n<li>"))</li></ui></td>"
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
            generator_settings += "<td><ui><li>\(model.getLocationNames().joined(separator: "</li>\n<li>"))</li></ui></td>"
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
            generator_settings += "<td><ui><li>\(model.getGradesList().joined(separator: "</li>\n<li>"))</li></ui></td>"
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
            generator_settings += "<td><ui><li>\(model.getEthnicitiesList().joined(separator: "</li>\n<li>"))</li></ui></td>"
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
            generator_settings += "<td><ui><li>\(model.getNativeLanguageList().joined(separator: "</li>\n<li>"))</li></ui></td>"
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

        let minimum = model.dataItems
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
//    func getData(model: StatisticsReportViewModel) -> [ScreeningData] {
//        if let data = data {
//            return data
//        }
//        data = model.getData()
//        return data!
//    }
}


extension StatisticsReportComposer {
   
    
    func NV3DGraphCountAndPercentage(name: String, div_name: String, labels: [String], series: [String]) -> String {

        var html = "<div id=\"\(div_name)\">\n"
        html += "<svg style=\"width:100%;height:\(labels.count * 20 + 100)px;\"></svg>\n"
        html += "</div>\n"
        html += "<script>\n"
        html += json(name: name, div_name: div_name, labels: labels, series: series)

        html += "var formatCount = d3.format(\",.0f\"),\n"
        html += "formatTime = d3.time.format(\"%H:%M\"),\n"
        html += "formatMinutes = function(d) { return formatTime(new Date(2012, 0, 1, 0, d)); };\n"

        html += "function show\(div_name)(){\n"
        html += "nv.addGraph(function() {\n"
        html += "var chart = nv.models.multiBarHorizontalChart()\n"
        html += ".x(function(d) { return d.label })\n"
        html += ".y(function(d) { return d.value })\n"
        html += ".margin({top: 30, right: 20, bottom: 50, left: 250})\n"
        html += ".showValues(true)\n"
        html += ".duration(350)\n"
        html += ".showControls(false);\n"

        html += "chart.valueFormat(formatMinutes);\n"

        html += "chart.yAxis\n"
        html += ".tickFormat(formatMinutes);\n"
        html += "d3.select('#\(div_name) svg')\n"
        html += ".datum(\(div_name))\n"
        html += ".call(chart);\n"
        html += "nv.utils.windowResize(chart.update);\n"

        html += "return chart;\n"
        html += "});\n"
        html += "}\n"
        html += "show\(div_name)();\n"
        html += "</script>\n"

        return html
    }



    func NV3DGraphTime(name: String, div_name: String, labels: [String], series: [String]) -> String {

        var html = "<div id=\"\(div_name)\">\n"
        html += "<svg style=\"width:100%;height:\(labels.count * 20 + 100)px;\"></svg>\n"
        html += "</div>\n"
        html += "<script>\n"
        html += json(name: name, div_name: div_name, labels: labels, series: series)

        html += "var formatCount = d3.format(\",.0f\"),\n"
        html += "formatTime = d3.time.format(\"%H:%M\"),\n"
        html += "formatMinutes = function(d) { return formatTime(new Date(2012, 0, 1, 0, d)); };\n"

        html += "function show\(div_name)(){\n"
        html += "nv.addGraph(function() {\n"
        html += "var chart = nv.models.multiBarHorizontalChart()\n"
        html += ".x(function(d) { return d.label })\n"
        html += ".y(function(d) { return d.value })\n"
        html += ".margin({top: 30, right: 20, bottom: 50, left: 250})\n"
        html += ".showValues(true)\n"
        html += ".duration(350)\n"
        html += ".showControls(false);\n"

        html += "chart.valueFormat(formatMinutes);\n"

        html += "chart.yAxis\n"
        html += ".tickFormat(formatMinutes);\n"
        html += "d3.select('#\(div_name) svg')\n"
        html += ".datum(\(div_name))\n"
        html += ".call(chart);\n"
        html += "nv.utils.windowResize(chart.update);\n"

        html += "return chart;\n"
        html += "});\n"
        html += "}\n"
        html += "show\(div_name)();\n"
        html += "</script>\n"

        return html
    }




    func NV3DGraph(name: String, div_name: String, labels: [String], series: [String], percentage: Bool) -> String {

        var html = "<div id=\"\(div_name)\">\n"
        html += "<svg style=\"width:100%;height:\(labels.count * 20 + 100)px;\"></svg>\n"
        html += "</div>\n"
        html += "<script>\n"
        html += json(name: name, div_name: div_name, labels: labels, series: series)

        html += "function show\(div_name)(){\n"
        html += "nv.addGraph(function() {\n"
        html += "var chart = nv.models.multiBarHorizontalChart()\n"
        html += ".x(function(d) { return d.label })\n"
        html += ".y(function(d) { return d.value })\n"
        html += ".margin({top: 30, right: 20, bottom: 50, left: 250})\n"
        html += ".showValues(true)\n"
        html += ".duration(350)\n"
        html += ".showControls(false);\n"

        //html += "chart.valueFormat(d3.format('\(format)'));\n" ORIGINAL
        if percentage == true {
            html += "chart.valueFormat(d3.format(\".0%\"));\n"
        }else{
            html += "chart.valueFormat(d3.format(\"d\"));\n"
        }

        html += "chart.yAxis\n"
        
        //html += ".tickFormat(d3.format('\(format)'));\n"
        if percentage == true{
            html += ".tickFormat(d3.format(\".0%\"));\n"
        }else{
            html += ".tickFormat(d3.format(\"d\"));\n"
        }
        
        
        html += "d3.select('#\(div_name) svg')\n"
        html += ".datum(\(div_name))\n"
        html += ".call(chart);\n"
        html += "nv.utils.windowResize(chart.update);\n"

        html += "return chart;\n"
        html += "});\n"
        html += "}\n"
        html += "show\(div_name)();\n"
        html += "</script>\n"

        print(html);
        return html
    }



    func NV3DGraphWithFloatingValue(name: String, div_name: String, labels: [String], series: [String]) -> String {

        let format = ".1f"

        var html = "<div id=\"\(div_name)\">\n"
        html += "<svg style=\"width:100%;height:\(labels.count * 20 + 100)px;\"></svg>\n"
        html += "</div>\n"
        html += "<script>\n"
        html += json(name: name, div_name: div_name, labels: labels, series: series)

        html += "function show\(div_name)(){\n"
        html += "nv.addGraph(function() {\n"
        html += "var chart = nv.models.multiBarHorizontalChart()\n"
        html += ".x(function(d) { return d.label })\n"
        html += ".y(function(d) { return d.value })\n"
        html += ".margin({top: 30, right: 20, bottom: 50, left: 250})\n"
        html += ".showValues(true)\n"
        html += ".duration(350)\n"
        html += ".showControls(false);\n"

        html += "chart.valueFormat(d3.format('\(format)'));\n"

        html += "chart.yAxis\n"
        html += ".tickFormat(d3.format('\(format)'));\n"
        html += "d3.select('#\(div_name) svg')\n"
        html += ".datum(\(div_name))\n"
        html += ".call(chart);\n"
        html += "nv.utils.windowResize(chart.update);\n"

        html += "return chart;\n"
        html += "});\n"
        html += "}\n"
        html += "show\(div_name)();\n"
        html += "</script>\n"
        
        return html
    }




    func json(name: String, div_name: String, labels: [String], series: [String]) -> String {
        let nv3d = json_data(labels: labels, series: series)

        var json = "var \(div_name) = [\n"
        json += "{\n"
        json += "\"key\": \"\(name)\",\n"
        json += "\"color\": \"#4f99b4\",\n"
        json += "\"values\": [\n"
        json += nv3d.joined(separator: ", ")
        json += "\n"
        json += "]\n"
        json += "}\n"
        json += "]\n"

        return json

    }

    func json_data(labels: [String], series: [String]) -> [String] {
        let count = min( labels.count, series.count )
        var json_data = [String]()

        for i in 0..<count {
            json_data.append("{\"label\" : \"\(labels[i])\" ,\"value\" : \(series[i])}")
        }

        return json_data
    }

}

extension StatisticsReportComposer {
    
   internal func getGeneralData(model: StatisticsReportViewModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Number of selected record(s)</td>\n"


    generator_settings += "<td>\(model.dataItems.count)</td>\n"

        return generator_settings
    }
    
    internal func max_num_ques(model: StatisticsReportViewModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Maximum number of questions</td>\n"

        Database.instance.loadAllQuestions()
        let count = Database.instance.rspQuestions.count + Database.instance.grammarticalQuestions.count + Database.instance.articulationQuestions.count

        generator_settings += "<td>\(count)</td>\n"

        return generator_settings
    }
    
    internal func lowestResult(model: StatisticsReportViewModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Lowest Result</td>\n"

        let minimum = model.dataItems
            .compactMap {$0.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation)}
            .reduce(999) { min($0, $1) }

        if minimum <= 1.0 {
            generator_settings += "<td>\(NSString(format: "%.1f", minimum * 100)) % passed</td>\n"
        } else {
            generator_settings += "<td>No data</td>\n"
        }

        return generator_settings
    }
    
    internal func highestResult(model: StatisticsReportViewModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Highest Result</td>\n"

        let maximum = model.dataItems
            .compactMap {$0.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation)}
            .reduce(-1) { max($0, $1) }

        if maximum >= 0 {
            generator_settings += "<td>\(NSString(format: "%.1f", maximum * 100)) % passed</td>\n"
        } else {
            generator_settings += "<td>No data</td>\n"
        }


        return generator_settings
    }
    
    internal func percentage_Passed_Child(model: StatisticsReportViewModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Percentage of children that passed the screening based on pass criteria</td>\n"


        let total = model.dataItems
            .compactMap {$0.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation)}

        if total.count != 0 {
            let passed = total.filter { PassPercentageValue().value < Int($0 * 100) }
            let 割合 = Double(passed.count) / Double(total.count)
            generator_settings += "<td>\(NSString(format: "%.1f", 割合 * 100)) %</td>\n"
        } else {
            generator_settings += "<td>No data</td>\n"
        }


        return generator_settings
    }
    
    internal func average(model: StatisticsReportViewModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Average</td>\n"

        let total = model.dataItems
            .compactMap {$0.accuracyForStatistics(rsp: model.include_receptive_expressive_language, grammartical: model.include_grammatical_question, articulation: model.include_articulation)}
            .map { $0 * 100 }
        let sum = total.reduce(0, +)


        if total.count != 0 {
            let 割合 = Double(sum) / Double(total.count)
            generator_settings += "<td>\(NSString(format: "%.1f", 割合)) %</td>\n"
        } else {
            generator_settings += "<td>No data</td>\n"
        }


        return generator_settings
    }
    
    internal func median(model: StatisticsReportViewModel) -> String {
        var generator_settings = ""

        generator_settings += "<tr>\n"
        generator_settings += "<td>Median</td>\n"

        let data = model.dataItems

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
