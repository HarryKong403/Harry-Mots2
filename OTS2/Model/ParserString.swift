//
//  ParserString.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import class Foundation.NSCharacterSet

extension String {
    
    var isEmptyOrWhitespace: Bool {
        return isEmpty || trimmingCharacters(in: .whitespaces) == ""
    }
    
    var isNotEmptyOrWhitespace: Bool {
        return !isEmptyOrWhitespace
    }
    
}

// MARK: Parser
public class ParserString {
    
    private let columnCount: Int
    public let headers: [String]
    public let keyedRows: [[String: String]]?
    public let rows: [[String]]
    
    public init(with string: String, separator: String = ",", headers: [String]? = nil) {
        var parsedLines = ParserString.records(from: string.replacingOccurrences(of: "\r\n", with: "\n")).map { ParserString.cells(forRow: $0, separator: separator) }
        self.headers = headers ?? parsedLines.removeFirst()
        rows = parsedLines
        columnCount = self.headers.count
        
        let tempHeaders = self.headers
        keyedRows = rows.map { field -> [String: String] in
            var row = [String: String]()
            // Only store value which are not empty
            for (index, value) in field.enumerated() where value.isNotEmptyOrWhitespace {
                if index < tempHeaders.count {
                    row[tempHeaders[index]] = value
                }
            }
            return row
        }
    }
   
    public convenience init(with string: String, headers: [String]?) {
        self.init(with: string, separator:",", headers:headers)
    }
    

    internal static func cells(forRow string: String, separator: String = ",") -> [String] {
        return ParserString.split(separator, string: string).map { element in
            if let first = element.first, let last = element.last , first == "\"" && last == "\"" {
                let range = element.index(after: element.startIndex) ..< element.index(before: element.endIndex)
                return String(element[range])
            }
            return element
        }
    }
    
    internal static func records(from string: String) -> [String] {
        return ParserString.split("\n", string: string).filter { $0.isNotEmptyOrWhitespace }
    }

    private static func split(_ separator: String, string: String) -> [String] {
        
        func oddNumberOfQuotes(_ string: String) -> Bool {
            return string.components(separatedBy: "\"").count % 2 == 0
        }
        
        let initial = string.components(separatedBy: separator)
        var merged = [String]()
        for newString in initial {
            guard let record = merged.last , oddNumberOfQuotes(record) == true else {
                merged.append(newString)
                continue
            }
            merged.removeLast()
            let lastElement = record + separator + newString
            merged.append(lastElement)
        }
        return merged
    }
    
}

