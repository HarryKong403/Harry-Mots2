//
//  StringExtension.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation

import Foundation

extension String {
    func stringByAppendingPathComponent(path: String) -> String {
        return (self as NSString).appendingPathComponent(path)
    }
    
    var pathExtension: String {
        
        get {
            return (self as NSString).pathExtension
        }
    }
    
    
    var stringByDeletingPathExtension: String {
        
        get {
            return (self as NSString).deletingPathExtension
        }
    }
}
