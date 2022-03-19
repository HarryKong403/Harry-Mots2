//
//  ReportHTMLGenerator.swift
//  ReportPage
//
//  Created by Luke Wangsness on 9/17/21.
//

import Foundation
import UIKit

class ReportHTMLGenerator: NSObject {
    
    static func generate(sliderValues: SliderValues, otherComments: String, radarImage: UIImage?, barImage: UIImage?) -> String {
        var html = ""
        
        if let header = Bundle.main.path(forResource: "result", ofType: "html") {
            html += (try! NSString(contentsOfFile: header, encoding: String.Encoding.utf8.rawValue)) as String
        }
        
        let radarPNG = convertToPNG(radarImage)
        if let radar_png = radarPNG {
            let radar_base64 = radar_png.base64EncodedString(options: NSData.Base64EncodingOptions.lineLength64Characters)
            let radar_src = "data:image/png;base64,\(radar_base64)"
            html = html.replacingOccurrences(of: "radar.png", with: radar_src, options: [], range: nil)
        }
        
        let barPNG = convertToPNG(barImage)
        if let bar_png = barPNG {
            let bar_base64 = bar_png.base64EncodedString(options: NSData.Base64EncodingOptions.lineLength64Characters)
            let bar_src = "data:image/png;base64,\(bar_base64)"
            html = html.replacingOccurrences(of: "bar.png", with: bar_src, options: [], range: nil)
        }
        
        
        html = html.replacingOccurrences(of: "***Will be replaced with Screening Info***", with: basicInfo())
        html = html.replacingOccurrences(of: "***ANALYSIS1***", with: sliderValues.resultText)
        html = html.replacingOccurrences(of: "***Other Comments***", with: otherComments)
        html = html.replacingOccurrences(of: "***Will be replaced with Ovreview***", with: overview())
        html = html.replacingOccurrences(of: "***Will be replaced with Details***", with: detail())
        
        return html
    }
    
    private static func basicInfo() -> String {
        var info = ""
        
        // TODO: get from model
        let assessmentInfoFields = ["Screening Date", "Screening Time", "Child's First Name", "Child's Middle Name", "Child's Last Name", "Date of Birth", "Age", "Specialist's First Name", "Specialist's Last Name", "Primary Physician/Teacher's First Name", "Primary Physician/Teacher's Last Name", "Screening City", "Screening Zip Code", "Grade", "Vision Test", "Hearing Test"]
        
        for field in assessmentInfoFields {
            info += "<tr>"
            info += "<td>\(field)</td>"
            info += "<td>Placeholder</td>"
            info += "</tr>"
        }
        
        return info
    }
    
    private static func overview() -> String {
        var info = ""
        
        // TODO: get from model
        let overviewFields = ["Total Score", "Total Percentage", "Question(s) Not Answered"]
        
        for field in overviewFields {
            info += "<tr>"
            info += "<td>\(field)</td>"
            info += "<td>Placeholder</td>"
            info += "</tr>"
        }
        
        return info
    }
    
    private static func detail() -> String {
        var info = ""

        // TODO: get from model
        let questions = [
            Question(id: 1, text: "Question 1 Text", category: "Attention to Environment", correct: true),
            Question(id: 2, text: "Question 2 Text", category: "Play", correct: false),
            Question(id: 3, text: "Question 3 Text", category: "Semantics", correct: true)
        ]
        
        for question in questions {
            var qscore = ""
            if question.correct {
                info += "<tr bgcolor=\"#daeee4\">"
                qscore += "<p style=\"text-align:center;\">1</p>"
            } else {
                info += "<tr bgcolor=\"#fdf4f1\">"
                qscore += "<p style=\"text-align:center;\">0</p>"
            }
            
            info += "<td>\(question.id)</td>"
            info += "<td>\(question.text)</td>"
            info += "<td>\("0/0")</td>"
            info += "<td>\(question.category)</td>"
            info += "<td>\("")</td>"
            info += "<td>\("N/A")</td>"
            info += "<td>\(qscore)</td>"
            info += "</tr>"
        }
        
        return info
    }
    
    static func convertToPNG(_ image: UIImage?) -> NSData? {
        if let img = image {
            return img.pngData()! as NSData
        }
        
        let data: NSData? = nil
        return data
    }
    
}
