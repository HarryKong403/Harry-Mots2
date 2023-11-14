//
//  ConfigureOderViewModel.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 8/26/23.
//

import SwiftUI

class ConfigureOrderViewModel: ObservableObject {
        @Published var subjectiveScoringIsChecked = true
        @Published var additionalComments = true
        @Published var barChartIsChecked = true
        @Published var pieChartIsChecked = true
        @Published var radarChartIsChecked = true
        @Published var ObservationsIsChecked = true
        @Published var attentionIsChecked = true
        @Published var riskSummaryIsChecked = true
        @Published var furtherTestingIsChecked = true
        @Published var SummaryOfConclusionIsChecked = true
        @Published var accommodationIsChecked = true
        @Published var technologyDetailsIsChecked = true
        @Published var TestScoresIsChecked = true
        @Published var totalScoreIsChecked = true
        @Published var strengthIsChecked = false
        @Published var unansweredQuestionsIsChecked = true
        @Published var scatterPlotIsChecked = true
        @Published var allCategoriesIsChecked = true
        @Published var weakestChartIsChecked = true
    
    @Published var OrderItems: [ConfigureOrderModel]
    
    @Published var checkboxStates: [Bool] = [
        false, false, false, false, false, false, false, false,
        false, false, false, false, false, true, false, false, false
     ]
    
    init(OrderItems: [ConfigureOrderModel]) {
        self.OrderItems = [
            ConfigureOrderModel(name: "Subjective Scoring"),
            ConfigureOrderModel(name: "Additional Comments"),
            ConfigureOrderModel(name: "Bar Chart"),
            ConfigureOrderModel(name: "Scatter Plot"),
            ConfigureOrderModel(name: "Pie Chart"),
            ConfigureOrderModel(name: "Line Chart"),
            ConfigureOrderModel(name: "Radar Chart"),
            ConfigureOrderModel(name: "Observations & Impressions"),
            ConfigureOrderModel(name: "Attention, Emotion & Social Functioning"),
            ConfigureOrderModel(name: "Risk Summary"),
            ConfigureOrderModel(name: "Further Testing and Recommendation"),
            ConfigureOrderModel(name: "Accommodation and Instruction"),
            ConfigureOrderModel(name: "Technology Details"),
            ConfigureOrderModel(name: "Test Scores"),
            ConfigureOrderModel(name: "Summary of Conclusions"),
            ConfigureOrderModel(name: "Weakest Category")
            
        ]
    }
    
    
    
    func moveItem(from source: IndexSet, to destination: Int) {
          OrderItems.move(fromOffsets: source, toOffset: destination)
          checkboxStates.move(fromOffsets: source, toOffset: destination)
      }}

