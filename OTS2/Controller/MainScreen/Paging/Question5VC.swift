//
//  Question5VC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/5/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question5VC: QuestionBaseVC {
    
    // MARK: - Properties
    fileprivate let upperContainerView = UIView()
    fileprivate let bottomContainerView = UIView()
    
    let button1: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 1
        return button
    }()
    
    let button2: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 2
        return button
    }()
    
    let button3: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 3
        return button
    }()
    
    let button4: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 4
        return button
    }()
    
    let button5: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 5
        return button
    }()
    
    let button6: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 6
        return button
    }()
    
    let button7: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 7
        return button
    }()
    
    let button8: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 8
        return button
    }()
    
    let button9: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 9
        return button
    }()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        checkMarkFactory_ = CheckMarkNumberFactory()
        
        setupUpperContainerView()
        setup9Button()
        setupBottomContainerView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadButtons(num_of_buttons: 9)
    }
    
    // MARK: - Setup UI
    fileprivate func setupUpperContainerView() {
        
        // Add Container
        upperContainerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(upperContainerView)
        NSLayoutConstraint.activate([
            upperContainerView.topAnchor.constraint(equalTo: view.topAnchor, constant: 100),
            upperContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0),
            upperContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0),
            upperContainerView.heightAnchor.constraint(equalToConstant: 150)
        ])
        
        // Add Child VC to Container
        let instructionVC = InstructionVC()
        addChild(instructionVC)
        instructionVC.view.translatesAutoresizingMaskIntoConstraints = false
        upperContainerView.addSubview(instructionVC.view)
        NSLayoutConstraint.activate([
            instructionVC.view.topAnchor.constraint(equalTo: upperContainerView.topAnchor, constant: 0),
            instructionVC.view.leadingAnchor.constraint(equalTo: upperContainerView.leadingAnchor, constant: 0),
            instructionVC.view.trailingAnchor.constraint(equalTo: upperContainerView.trailingAnchor, constant: 0),
            instructionVC.view.bottomAnchor.constraint(equalTo: upperContainerView.bottomAnchor, constant: 0)
        ])
        instructionVC.didMove(toParent: self)
    }
    
    fileprivate func setup9Button() {
        
        let horizontalStack1 = ButtonsStackView(arrangedSubviews: [
            button1,
            button2,
            button3
        ])
        
        horizontalStack1.translatesAutoresizingMaskIntoConstraints = false
        
        
        let horizontalStack2 = ButtonsStackView(arrangedSubviews: [
            button4,
            button5,
            button6
        ])
        
        let horizontalStack3 = ButtonsStackView(arrangedSubviews: [
            button7,
            button8,
            button9
        ])
        
        horizontalStack3.translatesAutoresizingMaskIntoConstraints = false

        let verticalStack = VerticalStackView(arrangedSubviews: [
            horizontalStack1,
            horizontalStack2,
            horizontalStack3
        ])
        
        verticalStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(verticalStack)
        NSLayoutConstraint.activate([
            verticalStack.topAnchor.constraint(equalTo: upperContainerView.bottomAnchor, constant: 50),
            verticalStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            verticalStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])

    }
    
    fileprivate func setupBottomContainerView() {
        
        bottomContainerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bottomContainerView)
        NSLayoutConstraint.activate([
            bottomContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            bottomContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            bottomContainerView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: 0),
            bottomContainerView.heightAnchor.constraint(equalToConstant: 120)
        ])
        
        // Add Child VC to ContainerView
        let buttonsVC = ButtonsVC()
        addChild(buttonsVC)
        buttonsVC.view.translatesAutoresizingMaskIntoConstraints = false
        bottomContainerView.addSubview(buttonsVC.view)
        NSLayoutConstraint.activate([
            buttonsVC.view.topAnchor.constraint(equalTo: bottomContainerView.topAnchor, constant: 0),
            buttonsVC.view.leadingAnchor.constraint(equalTo: bottomContainerView.leadingAnchor, constant: 0),
            buttonsVC.view.trailingAnchor.constraint(equalTo: bottomContainerView.trailingAnchor, constant: 0),
            buttonsVC.view.bottomAnchor.constraint(equalTo: bottomContainerView.bottomAnchor, constant: 0)
        ])
        
        buttonsVC.didMove(toParent: self)
    }
    
}

// Custom Stack
class ButtonsStackView: UIStackView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.axis = .horizontal
        self.distribution = .fillEqually
        self.alignment = .center
        self.spacing = 8
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
//    override var intrinsicContentSize: CGSize {
//        return CGSize(width: 100, height: 100)
//    }
}

class VerticalStackView: UIStackView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.axis = .vertical
        self.spacing = 8
        self.distribution = .fillEqually
        self.alignment = .fill
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
