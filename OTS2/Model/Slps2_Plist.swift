//
//  Splpas2_Plist.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/10/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit


class Slps2_Plist {
    
    static let instance = Slps2_Plist()
    
    func getSwiftArrayFromPlist(name: String) -> (Array<Dictionary<String, String>>) {
        let path = Bundle.main.path(forResource: name, ofType: "plist")
        var arr: NSArray?
        arr = NSArray(contentsOfFile: path!)
        return (arr as! Array<Dictionary<String, String>>)
    }
    
    func getData() -> Array<Dictionary<String, String>> {
        let array = getSwiftArrayFromPlist(name: "slps2")
        return array
    }
    
 
}
