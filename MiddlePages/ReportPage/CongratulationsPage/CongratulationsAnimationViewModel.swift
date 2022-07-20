//
//  CongratulationsAnimationViewModel.swift
//  MiddlePages
//
//  Created by Janeta Paul Vincent Paul on 7/20/22.
//

import Foundation
import SwiftUI


class CongratulationsAnimationViewModel : ObservableObject{
    
    @Published var imageToBeAnimated : Image?
    @Published var arrayOfImagesToBeAnimated : [String]
    
    init( arrayOfImages : [String]? = nil){
        if let arrayOfImages = arrayOfImages {
            arrayOfImagesToBeAnimated = arrayOfImages
        }
        else {
            arrayOfImagesToBeAnimated = [""]
        }
    }// init
    
    
    func animate ( arrayOfImages : [String] ) {
        
        var imageIndex : Int = 0
        
        //update the array of images to be animated
        arrayOfImagesToBeAnimated = arrayOfImages
        
        Timer.scheduledTimer(withTimeInterval: 0.07, repeats: true) { timer in
            
            if imageIndex < self.arrayOfImagesToBeAnimated.count {
                self.imageToBeAnimated = Image(self.arrayOfImagesToBeAnimated[imageIndex])
                imageIndex += 1
            }
            else {
                timer.invalidate()
            }
        }
        
    }// func animate
    
    
}//class

