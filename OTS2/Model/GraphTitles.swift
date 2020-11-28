//
//  GraphTitles.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/27/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation
import SwiftUI

class GraphTitles {

    static let original = [
        "Number of Screenings per Location": 1,
        "Average Scores per Location": 2,
        "Number of Screenings per Grade": 3,
        "Average Scores by Grade": 4,
        "Average Scores by Category": 5,
        "Number of Children per Age": 6,
        "Average Scores by Age": 7,
        "Number of Screenings per Selected Time Period": 8,
        "Average Completion Time by Category": 9,
        "Average Completion Time by Age": 10,
        "Average Intelligibility Level by Age": 11,

        "Average Intelligibility Level by Native Language": 12,
        "Average Problem Solving Level by Native Language": 13,
        "Average Comprehension Level by Native Language": 14,

        "Average Intelligibility Level by Ethnicity": 15,
        "Average Problem Solving Level by Ethnicity": 16,
        "Average Comprehension Level by Ethnicity": 17,

        "Average Problem Solving Level by Gender": 18,
        "Average Comprehension Level by Gender": 19,
        "Average Problem Solving Level by Age": 20,
        "Average Comprehension Level by Age": 21,
        "Average Scores by Ethnicity": 22,
        "Average Scores by Native Language": 23,
        "Average Scores by Gender": 24,
        "Number of children by Native Language": 25,
        "Number of children by Ethnicity": 26,
        "Average Intelligibility Level by Gender": 27
    ]


    static var graphs = original
    
    static func sort() {
        let titles = Array(graphs.keys).sorted { $0 < $1 }
        graphs.removeAll()

        for i in titles.indices {
            graphs[titles[i]] = i + 1
        }
    }


    static func getArray() -> [(key: String, value: Int)] {
        return graphs.map { (key: $0.0, value: $0.1) }.sorted { $0.value < $1.value }
    }

    static func getTitles() -> [String] {
        let values = Array(graphs.values).sorted()
        var titles = [String]()

        for i in values {
            let title = GraphTitles.graphs.compactMap { $0.1 == i ? $0.0 : nil }
            if title.count != 0 {
                titles.append("Graph \(i). \(title[0])")
            }
        }

        return titles
    }

    static func getPlaceholders() -> String {
        sort()
        var s = ""
        let values = graphs.map { (key: $0.0, value: $0.1) }.sorted { $0.value < $1.value }.map{ $0.value }

        for v in values {
            s += "#Graph \(v)#\n"
        }
//        print(s)

        return s
    }
}
