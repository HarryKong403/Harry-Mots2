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
    
    fileprivate let labelTwo: UILabel = {
       let label = UILabel()
        label.text = "Problem Solving"
        label.font = UIFont(name: "PingFang HK", size: 17)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    fileprivate let labelThree: UILabel = {
       let label = UILabel()
        label.text = "Intelligibility"
        label.font = UIFont(name: "PingFang HK", size: 17)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    
    fileprivate let done_Button: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Done", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    var parent_: ResultViewController?
    
    let comprehension_ContainerView = CustomContainerView(frame: .zero)
    
    let comprehension_Slider = RangeSlider(frame: .zero)
    
    let problemSolving_ContainerView = CustomContainerView(frame: .zero)
    
    let problemSolving_Slider = RangeSlider(frame: .zero)
    
    let intelligibilty_ContainerView = CustomContainerView(frame: .zero)
    
    let intelligibility_Slider = RangeSlider(frame: .zero)
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        initializeViews()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        let margin: CGFloat = 20
        let width = view.bounds.width - 2 * margin
        let height: CGFloat = 30
        
        initializeSlider(slider: comprehension_Slider)
        comprehension_Slider.frame = CGRect(x: 0, y: 0, width: width, height: height)
        comprehension_Slider.center = comprehension_ContainerView.center
        
        initializeSlider(slider: problemSolving_Slider)
        problemSolving_Slider.frame = CGRect(x: 0, y: 0, width: width, height: height)
        problemSolving_Slider.center = problemSolving_ContainerView.center
        
        initializeSlider(slider: intelligibility_Slider)
        intelligibility_Slider.frame = CGRect(x: 0, y: 0, width: width, height: height)
        intelligibility_Slider.center = intelligibilty_ContainerView.center
        
        
    }
 
    //  MARK: - SetupViews
    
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
    
    func initializeViews() {
        
        view.addSubview(intelliLabel)
        view.addSubview(intelliSubLabel)
        view.addSubview(labelOne)
        view.addSubview(comprehension_ContainerView)
        view.addSubview(comprehension_Slider)
        view.addSubview(labelTwo)
        view.addSubview(problemSolving_ContainerView)
        view.addSubview(problemSolving_Slider)
        view.addSubview(labelThree)
        view.addSubview(intelligibilty_ContainerView)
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
            comprehension_ContainerView.topAnchor.constraint(equalTo: labelOne.bottomAnchor, constant: 8),
            comprehension_ContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            comprehension_ContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            labelTwo.topAnchor.constraint(equalTo: comprehension_ContainerView.bottomAnchor, constant: 8),
            labelTwo.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            labelTwo.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            problemSolving_ContainerView.topAnchor.constraint(equalTo: labelTwo.bottomAnchor, constant: 8),
            problemSolving_ContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            problemSolving_ContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            labelThree.topAnchor.constraint(equalTo: problemSolving_ContainerView.bottomAnchor, constant: 8),
            labelThree.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            labelThree.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            intelligibilty_ContainerView.topAnchor.constraint(equalTo: labelThree.bottomAnchor, constant: 8),
            intelligibilty_ContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            intelligibilty_ContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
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
        if let parent = parent_ {
            parent.updateIntelligibilityText()
        }
        dismiss(animated: true, completion: nil)
    }
    
    @objc func comprehensionValueChanged(_ slider: RangeSlider) {
        
        if let info = ScreeningDataManager.instance.currentInfo() {
            info.comprehension = NSNumber(value: Int(slider.upperValue))
        }
        ScreeningDataManager.instance.save()
    }

    
    @objc func problemSolvingValueChanged(_ slider: RangeSlider) {
        if let info = ScreeningDataManager.instance.currentInfo() {
            info.problem_solving = NSNumber(value: Int(slider.upperValue))
        }
        ScreeningDataManager.instance.save()
    }

    @objc func intelligibilityValueChanged(_ slider: RangeSlider) {
        
        if let info = ScreeningDataManager.instance.currentInfo() {
            info.intelligibility = NSNumber(value: Int(slider.upperValue))
        }
        ScreeningDataManager.instance.save()
    }
    
}

class CustomContainerView: UIView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        if frame == .zero {
            self.translatesAutoresizingMaskIntoConstraints = false
        }
        self.widthAnchor.constraint(equalToConstant: 500).isActive = true
        self.heightAnchor.constraint(equalToConstant: 50).isActive = true
        self.backgroundColor = UIColor.green.withAlphaComponent(0.05)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}


