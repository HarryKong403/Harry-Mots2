//
//  ConfigureOrderModel.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 8/25/23.
//

import Foundation
import SwiftUI

class ConfigureOrderModel: ObservableObject {
    let name: String
    @Published var isOptedOut: Bool = false
    
    init(name: String) {
        self.name = name
    }
    
    func updateIsOptedOut() {
        isOptedOut = true
    }
}
