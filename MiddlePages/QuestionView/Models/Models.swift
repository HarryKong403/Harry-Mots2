//
//  Models.swift
//  QuestionView
//
//  Created by mac on 11/13/21.
//

import Foundation

struct Model: Decodable, Identifiable {
   
    var id: Int
    var short_category_name: String
    var instruction: String
    var question: String
    var image: String
    var content: Content
    
}


struct Content: Decodable, Identifiable {
    var id: Int
    var correctIndex: Int
    var answers: [String]
    
}

