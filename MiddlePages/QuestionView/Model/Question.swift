//
//  Question.swift
//  MiddlePages
//
//  Created by Sampson Ezieme on 6/30/24.
//

import Foundation

struct Question: Codable {
    let id: String
    let text: String
    let category: String
    let subCategory: String
    let prompt: String
    let procedure: String
    let helpers: [String]
    let image: String
    let childViewImage: String
    let maxTime: Int
    let ageRange: [ClosedRange<Double>] // Parsed age ranges
    
    
    init(from dictionary: [String: Any]) {
        self.id = dictionary["id"] as? String ?? UUID().uuidString
        self.text = dictionary["question"] as? String ?? ""
        self.category = dictionary["category"] as? String ?? ""
        self.subCategory = dictionary["subCategory"] as? String ?? ""
        self.prompt = dictionary["prompt"] as? String ?? ""
        self.procedure = dictionary["procedure"] as? String ?? ""
        self.helpers = dictionary["helpers"] as? [String] ?? []
        self.image = dictionary["image"] as? String ?? ""
        self.childViewImage = dictionary["childViewImage"] as? String ?? ""
        self.maxTime = dictionary["maxTime"] as? Int ?? 0
        self.ageRange = Question.parseAgeRange(from: dictionary["ageRange"] as? String ?? "")
    }
    
    
    private static func parseAgeRange(from ageRangeString: String) -> [ClosedRange<Double>] {
        // Split the string into parts, e.g., "2 to 5 years" -> ["2", "5"]
        let components = ageRangeString.split(separator: " ").compactMap { Double($0) }
        guard components.count == 2 else { return [] }
        
        // Convert to ClosedRange<Double>
        let start = components[0]
        let end = components[1]
        return [start...end]
    }
}
