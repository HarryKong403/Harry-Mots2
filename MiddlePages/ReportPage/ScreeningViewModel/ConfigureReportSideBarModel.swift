//
//  ConfigureReportSideBarModel.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 6/19/23.
//

import Foundation

enum ConfigureReportSideBarModel: Int, CaseIterable {
    case TestScore
    case AttentionEmotion
    case ReviewSummary
    
    var title: String {
        switch self {
        case .TestScore: return "Test Score"
        case .AttentionEmotion: return "Attention+Emotion"
        case .ReviewSummary: return "Review Summary"
        }
    }
}
