//
//  MiddlePagesApp.swift
//  MiddlePages
//
//  Created by Luke Wangsness on 9/28/21.
//

import SwiftUI

@main
struct MiddlePagesApp: App {
    @StateObject var recentScreenings = RecentScreenings()
    
    var body: some Scene {
        WindowGroup {
//            RecentScreeningView(recentScreenings: recentScreenings)
            HomePage()
        }
    }
}
