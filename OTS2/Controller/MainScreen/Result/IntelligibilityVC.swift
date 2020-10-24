//
//  IntelligibilityVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/21/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class IntelligibilityVC: UIViewController {
    
    // MARK: - Properties
    
    fileprivate let intelliLabel: UILabel = {
       let label = UILabel()
        label.text = "Compared to other children this age, how would you rate this child for below categories?"
        label.textAlignment = .center
        label.numberOfLines = 0
        label.font = UIFont.systemFont(ofSize: 22, weight: .medium)
        label.font = UIFont(name: "PingFang HK", size: 22)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    fileprivate let intelliSubLabel: UILabel = {
       let label = UILabel()
        label.text = "Please move the slider button right or left on a 10-graded scale to rate the child's overall development based on your own experience and understanding."
        label.textAlignment = .left
        label.numberOfLines = 0
        label.font = UIFont(name: "PingFang HK", size: 17)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.heightAnchor.constraint(equalToConstant: 100).isActive = true
        return label
    }()
    
    fileprivate let labelOne: UILabel = {
       let label = UILabel()
        label.text = "Comprehension"
        label.font = UIFont(name: "PingFang HK", size: 17)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    fileprivate let comprehensionSliderContainerView: UIView = {
       let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.1)
        view.widthAnchor.constraint(equalToConstant: 500).isActive = true
        view.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return view
    }()
    
    fileprivate let labelTwo: UILabel = {
       let label = UILabel()
        label.text = "Problem Solving"
        label.font = UIFont(name: "PingFang HK", size: 17)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    fileprivate let problemSolvingSliderContainerView: UIView = {
       let view = UIView()
        view.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.1)
        view.translatesAutoresizingMaskIntoConstraints = false
        view.widthAnchor.constraint(equalToConstant: 500).isActive = true
        view.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return view
    }()
    
    fileprivate let labelThree: UILabel = {
       let label = UILabel()
        label.text = "Intelligibility"
        label.font = UIFont(name: "PingFang HK", size: 17)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    
    fileprivate let intelligibilitySliderContainerView: UIView = {
       let view = UIView()
        view.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.1)
        view.translatesAutoresizingMaskIntoConstraints = false
        view.widthAnchor.constraint(equalToConstant: 500).isActive = true
        view.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return view
    }()
    
    fileprivate let done_Button: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Done", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    var parent_: ResultViewController?
    
    let comprehension_Slider: UISlider = {
       let slider = UISlider()
        slider.minimumValue = 0.0
        slider.maximumValue = 20.0
        slider.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.1)
        slider.layer.cornerRadius = 12
        slider.clipsToBounds = true
        slider.translatesAutoresizingMaskIntoConstraints = false
        slider.widthAnchor.constraint(equalToConstant: 500).isActive = true
        slider.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return slider
    }()
    
    let problemSolving_Slider: UISlider = {
        let slider = UISlider()
        slider.minimumValue = 0.0
        slider.maximumValue = 20.0
        slider.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.1)
        slider.layer.cornerRadius = 12
        slider.clipsToBounds = true
        slider.translatesAutoresizingMaskIntoConstraints = false
        slider.widthAnchor.constraint(equalToConstant: 500).isActive = true
        slider.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return slider
    }()
    
    let intelligibility_Slider: UISlider = {
        let slider = UISlider()
        slider.minimumValue = 0.0
        slider.maximumValue = 20.0
        slider.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.1)
        slider.layer.cornerRadius = 12
        slider.clipsToBounds = true
        slider.translatesAutoresizingMaskIntoConstraints = false
        slider.widthAnchor.constraint(equalToConstant: 500).isActive = true
        slider.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return slider
    }()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        initializeViews()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

    }
 
    //  MARK: - SetupViews
    
    func initializeViews() {
        
        view.addSubview(intelliLabel)
        view.addSubview(intelliSubLabel)
        view.addSubview(labelOne)
        view.addSubview(comprehension_Slider)
        view.addSubview(labelTwo)
        view.addSubview(problemSolving_Slider)
        view.addSubview(labelThree)
        view.addSubview(intelligibility_Slider)
        view.addSubview(done_Button)
        
        NSLayoutConstraint.activate([
            intelliLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: 20),
            intelliLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            intelliLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            intelliSubLabel.topAnchor.constraint(equalTo: intelliLabel.bottomAnchor, constant: 8),
            intelliSubLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            intelliSubLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            labelOne.topAnchor.constraint(equalTo: intelliSubLabel.bottomAnchor, constant: 8),
            labelOne.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            labelOne.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            comprehension_Slider.topAnchor.constraint(equalTo: labelOne.bottomAnchor, constant: 8),
            comprehension_Slider.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            comprehension_Slider.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            labelTwo.topAnchor.constraint(equalTo: comprehension_Slider.bottomAnchor, constant: 8),
            labelTwo.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            labelTwo.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            problemSolving_Slider.topAnchor.constraint(equalTo: labelTwo.bottomAnchor, constant: 8),
            problemSolving_Slider.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            problemSolving_Slider.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            labelThree.topAnchor.constraint(equalTo: problemSolving_Slider.bottomAnchor, constant: 8),
            labelThree.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            labelThree.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            intelligibility_Slider.topAnchor.constraint(equalTo: labelThree.bottomAnchor, constant: 8),
            intelligibility_Slider.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            intelligibility_Slider.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            done_Button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            done_Button.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -50)
        ])
        
        comprehension_Slider.addTarget(self, action: #selector(comprehensionValueChanged(_:)), for: .valueChanged)
        
        problemSolving_Slider.addTarget(self, action: #selector(problemSolvingValueChanged(_:)), for: .valueChanged)
        
        intelligibility_Slider.addTarget(self, action: #selector(intelligibilityValueChanged(_:)), for: .valueChanged)
        
        done_Button.addTarget(self, action: #selector(handleDoneButton), for: .touchUpInside)
    }
    

   // MARK: - Actions
    
    
    @objc func handleDoneButton() {
        dismiss(animated: true, completion: nil)
    }
    
    @objc func comprehensionValueChanged(_ slider: UISlider) {
        
        if let info = ScreeningDataManager.instance.currentInfo() {
            info.comprehension = slider.value as NSNumber
        }
        ScreeningDataManager.instance.save()
    }
    
    @objc func problemSolvingValueChanged(_ slider: UISlider) {
        if let info = ScreeningDataManager.instance.currentInfo() {
            info.problem_solving = slider.value as NSNumber
        }
        ScreeningDataManager.instance.save()
    }

    @objc func intelligibilityValueChanged(_ slider: UISlider) {
        
        if let info = ScreeningDataManager.instance.currentInfo() {
            info.intelligibility = slider.value as NSNumber
        }
        ScreeningDataManager.instance.save()
    }
    
}
