//
//  IntelligibilityVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/21/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class IntelligibilityVC: UIViewController {
    
    // MARK: - IBOutlets
    @IBOutlet weak var comprehensionSliderContainerView: UIView!
    @IBOutlet weak var problemSolvingSliderContainerView: UIView!
    @IBOutlet weak var intelligibilitySliderContainerView: UIView!
    
    // MARK: - Properties
    var parent_: ResultViewController?
    
    let comprehension_Slider = RangeSlider(frame: .zero)
    let problemSolving_Slider = RangeSlider(frame: .zero)
    let intelligibility_Slider = RangeSlider(frame: .zero)
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

       
       
    }
    
    // MARK: - setupViews
    
    func initializeViews() {
        
        view.addSubview(comprehension_Slider)
        
        
        view.addSubview(problemSolving_Slider)
        
        
        view.addSubview(intelligibility_Slider)
        
    }
    

   // MARK: - Actions
    
    @IBAction func doneButton_Pressed(_ sender: Any) {
    }
    
}
