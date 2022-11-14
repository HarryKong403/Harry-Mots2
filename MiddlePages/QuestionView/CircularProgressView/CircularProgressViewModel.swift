//
//  CircularProgressViewModel.swift
//  MiddlePages
//
//  Created by Janeta Paul Vincent Paul on 7/20/22.
//

import Foundation


class CircularProgressViewModel : ObservableObject{
    
    //Congratulations Page
    @Published var showCongratulationsPage = false
    
    func getProgressText(progress : Double) -> String {
        return String(format: "%2d%%", Int(progress * 100))
    }
    
    func checkTestProgress(progress : Double){
        if progress >= 1.0 {
            showCongratulationsPage = true
        }
    }
    
}
