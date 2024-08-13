//
//  Category.swift
//  MiddlePages
//
//  Created by Sampson Ezieme on 6/30/24.
//

import Foundation

struct Category: Identifiable {
    let id = UUID()
    let name: String
    var questions: [Question]
    var isEnabled: Bool
}
