//
//  Queue.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/11/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation


struct Queue {
    
    var items: [Int] = [Int]()
    
    mutating func append(item: Int) {
        items.append(item)
    }
    
    var count: Int {
        return items.count
    }
    
    mutating func shift() -> Int {
       return items.remove(at: 0)
    }
}

struct StringQueue {
    
    var items: [String] = [String]()
    
    mutating func append(item: String) {
        items.append(item)
    }
    
    var count: Int {
        return items.count
    }
    
    mutating func shift() -> String? {
        
        if items.count != 0 {
            return items.remove(at: 0)
        } else {
            return nil
        }
    }
}
