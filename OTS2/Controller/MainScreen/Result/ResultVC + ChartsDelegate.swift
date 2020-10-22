//
//  ResultVC + ChartsDelegate.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/22/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import Charts

extension ResultViewController: ChartViewDelegate {
    
    func scoring() -> [(categoryName: String, score: Double)] {
        
        var score = [(categoryName: String, score: Double)]()
        
        
        if let info = ScreeningDataManager.instance.currentInfo() {
            for each_category in Database.instance.overviewInfo {
                var answered = 0
                var passed = 0
                
                let questions = Database.instance.getQuestionIDs(forId: each_category.category_id)
                
                for question in questions {
                    if let answer = info.find_answer_by_question_id(id: question) {
                        if( answer.result == "Passed" ) {
                            answered += 1
                            passed += 1
                        }
                        
                        if( answer.result == "Failed" ) {
                            answered += 1
                        }
                    }
                }
                
                var y = 0.0
                
                if( answered != 0 ) {
                    y = Double(passed) / Double(answered) * 100
                }
                
                let x = (each_category.category_name, y)
                
                score.append(x)
            }
        }
        
        return score
    }
    
    class RadarAxisFormatDelegate: NSObject, IAxisValueFormatter {
        
        func getShortCategories() -> [String] {
            var categories = [String]()
            
            for each_category in Database.instance.overviewInfo {
                categories.append(each_category.short_category_name)
            }
            
            return categories
        }
        
        func stringForValue(_ value: Double, axis: AxisBase?) -> String {
            
            let labels = getShortCategories()
            
            if( 0 <= value && value < Double(labels.count) )
            {
                return labels[Int(value)]
            }
            
            return "???"
        }
    }
    
    class BarAxisFormatDelegate: NSObject, IAxisValueFormatter {
        func getCategories() -> [String] {
            var categories = [String]()
            
            for each_category in Database.instance.overviewInfo {
                categories.append(each_category.category_name)
            }
            
            return categories
        }
        
        
        func stringForValue(_ value: Double, axis: AxisBase?) -> String {
            
            let labels = getCategories()
            
            if( 0 <= value && value < Double(labels.count) )
            {
                return labels[Int(value)]
            }
            
            return "???"
        }
    }
    
    
}


