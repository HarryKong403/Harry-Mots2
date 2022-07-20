//
//  ChangeRatingSliders.swift
//  ReportPage
//
//  Created by Luke Wangsness on 9/9/21.
//

import Foundation

class SliderValues: ObservableObject {
    @Published var comprehensionSliderValue: Double = 5
    @Published var problemSolvingSliderValue: Double = 5
    @Published var intelligibilitySliderValue: Double = 5
    var resultText: String {
        generateSummaryText()
    }
    
    
    func updateSliderValues(comprehensionSliderValue newCompVal: Double,
                            problemSolvingSliderValue newProbVal: Double,
                            intelligibilitySliderValue newIntelVal: Double) {
        comprehensionSliderValue = newCompVal
        problemSolvingSliderValue = newProbVal
        intelligibilitySliderValue = newIntelVal
        print("\(comprehensionSliderValue)")
    }
    
    private func judge(_ rating: Double) -> String {
        let poor: Range<Double> = 1 ..< 4
        let fair: Range<Double> = 4 ..< 7
        let good: Range<Double> = 7 ..< 9
        let excellent: Range<Double> = 9 ..< 11
        
        switch rating {
            case 0:
                return "was not rated"
            
            case poor:
                return "was rated as poor"

            case fair:
                return "was rated as fair"

            case good:
                return "was rated as good"

            case excellent:
                return "was rated as excellent"
            
            default:
                return "was rated as excellent"
        }
    }

    func generateSummaryText() -> String {
        // TODO: update to actual child's information
        var resultText = """
                John Smith is a 1 year old male. He was seen for assessment on 2021/8/23. He scored 100% on the test.
                """
        resultText += " His comprehension \(judge(comprehensionSliderValue)). "
        resultText += "His problem solving \(judge(problemSolvingSliderValue)). "
        resultText += "His intelligibility \(judge(intelligibilitySliderValue)). "
        
        //TODO: make dynamic based on questions answered
        resultText += "Comprehension, Grammatical, and Articulation type questions were included in this screening."
        
        return resultText
    }
}
