//
//  ConfigureOderViewModel.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 8/26/23.
//

import SwiftUI

class ConfigureOrderViewModel: ObservableObject {
    @Published var subjectiveScoringIsChecked = true
    @Published var additionalComments = false
    @Published var barChartIsChecked = false
    @Published var scatterPlotIsChecked    = true
    @Published var pieChartIsChecked = true
    @Published var radarChartIsChecked = true
    @Published var ObservationsIsChecked = true
    @Published var attentionIsChecked = true
    @Published var riskSummaryIsChecked = true
    @Published var furtherTestingIsChecked = true
    @Published var accommodationIsChecked = true
    @Published var technologyDetailsIsChecked = true
  //  @Published var TestScoresIsChecked = true
    
    @Published var OrderItems: [ConfigureOrderModel] = []
    
    var publishedVars: [Published<Bool>.Publisher] {
        return [$subjectiveScoringIsChecked, $additionalComments, $barChartIsChecked, $scatterPlotIsChecked, $pieChartIsChecked, $radarChartIsChecked, $ObservationsIsChecked, $attentionIsChecked, $riskSummaryIsChecked, $furtherTestingIsChecked, $accommodationIsChecked, $technologyDetailsIsChecked, $TestScoresIsChecked]

    }
    
    var initialOrderItems: [ConfigureOrderModel] {
        let names = [
            "Subjective Scoring", "Additional Comments", "Bar Chart",
            "Scatter Plot", "Pie Chart", "Radar Chart",
            "Observations & Impressions", "Attention, Emotion & Social Functioning",
            "Risk Summary", "Further testing and Recommendation",
            "Accommodation and Instruction", "Technology details(AAC device i.e)",
            "Test Scores"
        ]
        
        return names.map { name in
            ConfigureOrderModel(name: name)
        }
    }
    
    init() {
        OrderItems = initialOrderItems
    }
    
    func moveItem(from: IndexSet, to: Int) {
        OrderItems.move(fromOffsets: from, toOffset: to)
    }
}



//class ConfigureOderViewModel: ObservableObject {
//    @Published var barChartIsChecked = true
//    @Published var OrderItems: [ConfigureOrderModel] = []
//
//    init() {
//        OrderItems = [
//            ConfigureOrderModel(name: "Subjective Scoring", isChecked: false),
//            ConfigureOrderModel(name: "Additional Comments", isChecked: false),
//            ConfigureOrderModel(name: "Bar Chart", isChecked: barChartIsChecked),
//            ConfigureOrderModel(name: "Scatter Plot", isChecked: false),
//            ConfigureOrderModel(name: "Pie Chart", isChecked: false),
//            ConfigureOrderModel(name: "Radar Chart", isChecked: false),
//            ConfigureOrderModel(name: "Observations & Impressions", isChecked: false),
//            ConfigureOrderModel(name: "Attention, Emotion & Social Functioning", isChecked: false),
//            ConfigureOrderModel(name: "Risk Summary", isChecked: false),
//            ConfigureOrderModel(name: "Further testing and Recommendation", isChecked: false),
//            ConfigureOrderModel(name: "Accommodation and Instruction", isChecked: false),
//            ConfigureOrderModel(name: "Technology details(AAC device i.e)", isChecked: false),
//            ConfigureOrderModel(name: "Test Scores", isChecked: false)
//        ]
//    }
//
//    func moveItem(from: IndexSet, to: Int) {
//        OrderItems.move(fromOffsets: from, toOffset: to)
//    }
//}


