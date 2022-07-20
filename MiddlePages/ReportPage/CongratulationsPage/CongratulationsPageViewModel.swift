//
//  CongratulationsPageViewModel.swift
//  MiddlePages
//
//  Created by Janeta Paul Vincent Paul on 7/20/22.
//

import Foundation

class CongratulationsPageViewModel : ObservableObject {
    
    let secondsToDelay = 8.0
    
    // Report
    @Published var showReport = false
    
    
    // display the report view with a delay
    func displayReportPageWithDelay(){
        DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
            self.showReport = true
        }
    }
    
}

