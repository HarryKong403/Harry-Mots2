//
//  StatisticsReportComposer.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/20/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import WebKit

class StatisticsReportComposer: NSObject {

    let pathToInvoiceHTMLTemplate = Bundle.main.path(forResource: "statistics_report", ofType: "html")
    var pdf_filename = "report.pdf"
    
    var data: [ScreeningData]? = nil
    
    override init() {
        super.init()
    }
    
    func renderInvoice(model: StatisticsReportModel) -> String? {
        
        do {
            
            var HTMLContent = try String(contentsOfFile: pathToInvoiceHTMLTemplate!)
            
            var generator_settings = ""
            generator_settings += categories(model: model)
            generator_settings += span(model: model)
            generator_settings += period(model: model)
            generator_settings += dayOfTheWeek(model: model)
            generator_settings += studentName(model: model)
            generator_settings += clinicianName(model: model)
            generator_settings += teacherName(model: model)
            generator_settings += age(model: model)
            generator_settings += schoolYear(model: model)
            generator_settings += criteria(model: model)
            generator_settings += race(model: model)
            generator_settings += language(model: model)
            generator_settings += gender(model: model)

            var results = ""

            results += numberOfRecords(model: model)
            results += numberOfQuestions(model: model)
            results += minimumCorrectAnswerRate(model: model)
            results += highestCorrectAnswerRate(model: model)
            results += percentageOfChildrenWhoExceedTheStandard(model: model)
            results += averageValue(model: model)
            results += median(model: model)

            
        } catch {
            
        }
        return nil
    }
    
    func getData(model: StatisticsReportModel) -> [ScreeningData] {
        if let data = data {
            return data
        }
        data = model.getData()
        return data!
    }
}
