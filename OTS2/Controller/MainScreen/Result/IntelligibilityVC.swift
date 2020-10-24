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
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        initializeSubviews()
    }
    
    // MARK: - setupViews
    
    func initializeSlider(slider: RangeSlider) {
        slider.data.removeAll()
        slider.data.append(("N/A", UIColor.black.cgColor))
        slider.data.append(("1", UIColor.red.cgColor))
        slider.data.append(("2", UIColor.red.cgColor))
        slider.data.append(("3", UIColor.red.cgColor))
        slider.data.append(("4", UIColor.red.cgColor))
        slider.data.append(("5", UIColor.yellow.cgColor))
        slider.data.append(("6", UIColor.yellow.cgColor))
        slider.data.append(("7", UIColor.yellow.cgColor))
        slider.data.append(("8", UIColor.green.cgColor))
        slider.data.append(("9", UIColor.green.cgColor))
        slider.data.append(("10", UIColor.green.cgColor))
    }
    
    func initializeSubviews() {
        
        initializeSlider(slider: comprehension_Slider)
        comprehension_Slider.frame = comprehensionSliderContainerView.frame
        
        initializeSlider(slider: problemSolving_Slider)
        problemSolving_Slider.frame = problemSolvingSliderContainerView.frame
        
        initializeSlider(slider: intelligibility_Slider)
        intelligibilitySliderContainerView.frame = intelligibilitySliderContainerView.frame
        
        if let info = ScreeningDataManager.instance.currentInfo() {
            comprehension_Slider.upperValue = CGFloat(info.comprehension?.doubleValue)
            
        }
    }
    
    func initializeViews() {
        
        view.addSubview(comprehension_Slider)
        
        
        view.addSubview(problemSolving_Slider)
        
        
        view.addSubview(intelligibility_Slider)
        
    }
    

   // MARK: - Actions
    
    @IBAction func doneButton_Pressed(_ sender: Any) {
    }
    
}
