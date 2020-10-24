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
            
            comprehension_Slider.upperValue = CGFloat(info.comprehension.doubleValue)
            problemSolving_Slider.upperValue = CGFloat(info.comprehension.doubleValue)
            intelligibility_Slider.upperValue = CGFloat(info.intelligibility.doubleValue)
            
        }
    }
    
    func initializeViews() {
        
        view.addSubview(comprehension_Slider)
        comprehension_Slider.addTarget(self, action: #selector(comprehensionValueChanged(_:)), for: .valueChanged)
        
        
        view.addSubview(problemSolving_Slider)
        problemSolving_Slider.addTarget(self, action: #selector(problemSolvingValueChanged(_:)), for: .valueChanged)
        
        view.addSubview(intelligibility_Slider)
        intelligibility_Slider.addTarget(self, action: #selector(intelligibilityValueChanged(_:)), for: .valueChanged)
    }
    

   // MARK: - Actions
    
    @IBAction func doneButton_Pressed(_ sender: Any) {
        // Impooooooostanttttttttt
    }
    
    @objc func comprehensionValueChanged(_ slider: RangeSlider) {
        
        if let info = ScreeningDataManager.instance.currentInfo() {
            info.comprehension = slider.upperValue as NSNumber
        }
        ScreeningDataManager.instance.save()
    }
    
    @objc func problemSolvingValueChanged(_ slider: RangeSlider) {
        if let info = ScreeningDataManager.instance.currentInfo() {
            info.problem_solving = slider.upperValue as NSNumber
        }
        ScreeningDataManager.instance.save()
    }

    @objc func intelligibilityValueChanged(_ slider: RangeSlider) {
        
        if let info = ScreeningDataManager.instance.currentInfo() {
            info.intelligibility = slider.upperValue as NSNumber
        }
        ScreeningDataManager.instance.save()
    }
    
}
