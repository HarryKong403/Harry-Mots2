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
