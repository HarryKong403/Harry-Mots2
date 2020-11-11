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
//
//    func renderInvoice(model: StatisticsReportModel) -> String? {
//
//        do {
//
//            var HTMLContent = try String(contentsOfFile: pathToInvoiceHTMLTemplate!)
//
//            var generator_settings = ""
//            generator_settings += categories(model: model)
//            generator_settings += span(model: model)
//            generator_settings += period(model: model)
//            generator_settings += dayOfTheWeek(model: model)
//            generator_settings += studentName(model: model)
//            generator_settings += clinicianName(model: model)
//            generator_settings += teacherName(model: model)
//            generator_settings += age(model: model)
//            generator_settings += schoolYear(model: model)
//            generator_settings += criteria(model: model)
//            generator_settings += race(model: model)
//            generator_settings += language(model: model)
//            generator_settings += gender(model: model)
//
//            var results = ""
//
//            results += numberOfRecords(model: model)
//            results += numberOfQuestions(model: model)
//            results += minimumCorrectAnswerRate(model: model)
//            results += highestCorrectAnswerRate(model: model)
//            results += percentageOfChildrenWhoExceedTheStandard(model: model)
//            results += averageValue(model: model)
//            results += median(model: model)
//
//            HTMLContent = HTMLContent.replacingOccurrences(of: "#GENERATOR_SETTINGS#", with: generator_settings)
//            HTMLContent = HTMLContent.replacingOccurrences(of: "#RESULT#", with: results)
//
//            GraphTitles.sort()
//            let placeholder = GraphTitles.getPlaceholders()
//            HTMLContent = HTMLContent.replacingOccurrences(of: "#Graphs#", with: placeholder)
//
//            let functions = [
//                1: self.Graph1,
//                2: self.Graph2,
//                3: self.Graph3,
//                4: self.Graph4,
//                5: self.Graph5,
//                6: self.Graph6,
//                7: self.Graph7,
//                8: self.Graph8,
//                9: self.Graph9,
//                10: self.Graph10,
//                11: self.Graph11,
//                12: self.Graph12,
//                13: self.Graph13,
//                14: self.Graph14,
//                15: self.Graph15,
//                16: self.Graph16,
//                17: self.Graph17,
//                18: self.Graph18,
//                19: self.Graph19,
//                20: self.Graph20,
//                21: self.Graph21,
//                22: self.Graph22,
//                23: self.Graph23,
//                24: self.Graph24,
//                25: self.Graph25,
//                26: self.Graph26,
//                27: self.Graph27
//            ]
//
//            // 1. Sort and number by graph title -> GraphTitles.graphs
//            // 2. Get graph titles in sorted numerical order -> $0.key
//            // 3. Look at the dictionary and get the ID from the graph title（1, 2, 3, 4....）
//            // 4. original Look at the original numbers（functionNumber）を得る
//            // 5. functionNumberからグラフ関数を得る
//
//            let graphArray = GraphTitles.getArray()
//            graphArray.forEach {
//                let graphTitleToBeShown = $0.key
//                let value = GraphTitles.graphs[graphTitleToBeShown]!
//
//                let functionNumber = GraphTitles.original[graphTitleToBeShown]!
//
//                if let graphFunc = functions[functionNumber] {
//                    let title = "<h3>Graph \(value) \(graphTitleToBeShown)</h3>\n"
//                    let graph = graphFunc(model)
//                    let g = title + graph
//
//                    HTMLContent = HTMLContent.replacingOccurrences(of: "#Graph \(value)#", with: g)
//                }
//            }
//
//            // The HTML code is ready.
//            return HTMLContent
//
//        } catch {
//            print("Unable to open and use HTML template files.")
//        }
//
//        return nil
//    }
//
    func exportHTMLContentToPDF(webView: WKWebView) {
        let printPageRenderer = CustomPrintPageRenderer()

        //        let printFormatter = UIMarkupTextPrintFormatter(markupText: HTMLContent)
        let printFormatter = webView.viewPrintFormatter()
        printPageRenderer.addPrintFormatter(printFormatter, startingAtPageAt: 0)

        let pdfData = drawPDFUsingPrintPageRenderer(printPageRenderer: printPageRenderer)

        pdf_filename = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0].appendingFormat("/report.pdf")
        pdfData?.write(toFile: pdf_filename, atomically: true)

    }


    func exportHTMLContentToPDF2(HTMLContent: String) {
        let printPageRenderer = CustomPrintPageRenderer()

        let printFormatter = UISimpleTextPrintFormatter(text: HTMLContent)
        printPageRenderer.addPrintFormatter(printFormatter, startingAtPageAt: 0)

        let pdfData = drawPDFUsingPrintPageRenderer(printPageRenderer: printPageRenderer)

        pdf_filename = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0].appendingFormat("/report.pdf")

        pdfData?.write(toFile: pdf_filename, atomically: true)

    }


    func drawPDFUsingPrintPageRenderer(printPageRenderer: UIPrintPageRenderer) -> NSData! {
        let data = NSMutableData()

        UIGraphicsBeginPDFContextToData(data, CGRect.zero, nil)

        for i in 0..<printPageRenderer.numberOfPages {
            UIGraphicsBeginPDFPage()
            printPageRenderer.drawPage(at: i, in: UIGraphicsGetPDFContextBounds())
        }

        UIGraphicsEndPDFContext()
        return data
    }


    func getData(model: StatisticsReportModel) -> [ScreeningData] {
        if let data = data {
            return data
        }
        data = model.getData()
        return data!
    }
}
