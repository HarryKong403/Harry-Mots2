//
//  ConfigureOrderModel.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 8/25/23.
//

import Foundation
import SwiftUI

struct ConfigureOrderModel: Identifiable, Codable {
    let id: String
    let name: String

    
    init(id: String = UUID().uuidString, name: String){
        self.id = id
        self.name = name
    }
    
}


//enum ConfigureOderModel: Int, CaseIterable, Identifiable, Codable {
//    var id: Int { rawValue }
//    case SubjectiveScoring
//    case AdditionalComments
//    case BarChart
//    case ScatterPlot
//    case PieChart
//    case RadarChart
//    case ObservationImpression
//    case AttentionEmotion
//    case RiskSummary
//    case SummaryOfConclusion
//    case FurtherTesting
//    case Accommodation
//    case TechnologyDetails
//    case TestScores
//
//    var title: String {
//        switch self {
//        case .SubjectiveScoring: return
//        case .AdditionalComments: return "Additional Comments"
//        case .BarChart: return "Bar Chart"
//        case .ScatterPlot: return "Scatter Plot"
//        case .PieChart: return "Pie Chart"
//        case .RadarChart: return "Radar Chart"
//        case .ObservationImpression: return "Observations & Impressions"
//        case .AttentionEmotion: return "Attention, Emotion & Social Functioning"
//        case .RiskSummary: return "Risk Summary"
//        case .SummaryOfConclusion: return "Summary of Conclusion"
//        case .FurtherTesting: return "Further testing and Recommendation"
//        case .Accommodation: return "Accommodation and Instruction"
//        case .TechnologyDetails: return "Technology details(AAC device i.e)"
//        case .TestScores: return "Test Scores"
//        }
//    }
//    static func move(from source:IndexSet, to destination: Int, data: inout [ConfigureOderModel]) {
//        data.move(fromOffsets: source, toOffset: destination)
//    }
//}
