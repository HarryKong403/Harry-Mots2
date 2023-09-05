//
//  ConfigureOderViewModel.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 8/26/23.
//

import SwiftUI

class ConfigureOrderViewModel: ObservableObject {
    //    @Published var subjectiveScoringIsChecked = true
    //    @Published var additionalComments = false
    //    @Published var barChartIsChecked = false
    //    @Published var scatterPlotIsChecked    = true
    //    @Published var pieChartIsChecked = true
    //    @Published var radarChartIsChecked = true
    //    @Published var ObservationsIsChecked = true
    //    @Published var attentionIsChecked = true
    //    @Published var riskSummaryIsChecked = true
    //    @Published var furtherTestingIsChecked = true
    //    @Published var accommodationIsChecked = true
    //    @Published var technologyDetailsIsChecked = true
    //    @Published var TestScoresIsChecked = true
    
    @Published var OrderItems: [ConfigureOrderModel]
    @Published var checkedStates: [Bool]
    
//    @State var configureOrder: ConfigureOrderModel
    
    //    var publishedVars: [Published<Bool>.Publisher] {
    //        return [$subjectiveScoringIsChecked, $additionalComments, $barChartIsChecked, $scatterPlotIsChecked, $pieChartIsChecked, $radarChartIsChecked, $ObservationsIsChecked, $attentionIsChecked, $riskSummaryIsChecked, $furtherTestingIsChecked, $accommodationIsChecked, $technologyDetailsIsChecked, $TestScoresIsChecked]
    //
    //    }
    //
    //    var initialOrderItems: [ConfigureOrderModel] {
    //        let names = [
    //            "Subjective Scoring", "Additional Comments", "Bar Chart",
    //            "Scatter Plot", "Pie Chart", "Radar Chart",
    //            "Observations & Impressions", "Attention, Emotion & Social Functioning",
    //            "Risk Summary", "Further testing and Recommendation",
    //            "Accommodation and Instruction", "Technology details(AAC device i.e)",
    //            "Test Scores"
    //        ]
    //
    //        return names.map { name in
    //            ConfigureOrderModel(name: name)
    //        }
    //    }
    
    init(OrderItems: [ConfigureOrderModel]) {
        self.OrderItems = [
            ConfigureOrderModel(name: "Subjective Scoring"),
            ConfigureOrderModel(name: "Additional Comments"),
            ConfigureOrderModel(name: "Bar Chart"),
            ConfigureOrderModel(name: "Scatter Plot"),
            ConfigureOrderModel(name: "Pie Chart"),
            ConfigureOrderModel(name: "Radar Chart"),
            ConfigureOrderModel(name: "Observations & Impressions"),
            ConfigureOrderModel(name: "Attention, Emotion & Social Functioning"),
            ConfigureOrderModel(name: "Risk Summary"),
            ConfigureOrderModel(name: "Further testing and Recommendation"),
            ConfigureOrderModel(name: "Accommodation and Instruction"),
            ConfigureOrderModel(name: "Technology details(AAC device i.e)"),
            ConfigureOrderModel(name: "Test Scores")
        ]
        self.checkedStates = Array(repeating: false, count: OrderItems.count)
    }
    
    
    
    func moveItem(from: IndexSet, to: Int) {
        OrderItems.move(fromOffsets: from, toOffset: to)
    }
    
    
    func updateIsOptedOut(OptedOut: Bool) {
//        configureOrder.isOptedOut = OptedOut
    }
}

