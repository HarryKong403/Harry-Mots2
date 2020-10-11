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
        
        let button1 = CustomButtonVC1(frame: .zero, title: "btn1")
        let button2 = CustomButtonVC1(frame: .zero, title: "btn2")
        let button3 = CustomButtonVC1(frame: .zero, title: "btn3")
        
        button1.backgroundColor = .systemYellow
        button1.translatesAutoresizingMaskIntoConstraints = false
        
        button2.backgroundColor = .systemPink
        button2.translatesAutoresizingMaskIntoConstraints = false
        
        button3.backgroundColor = .systemTeal
        button3.translatesAutoresizingMaskIntoConstraints = false
        
        let horizontalStack1 = ButtonsStackView(arrangedSubviews: [
            button1,
            button2,
            button3
        ])
        
        horizontalStack1.translatesAutoresizingMaskIntoConstraints = false
        
        let button4 = CustomButtonVC1(frame: .zero, title: "btn4")
        let button5 = CustomButtonVC1(frame: .zero, title: "btn5")
        let button6 = CustomButtonVC1(frame: .zero, title: "btn6")
        
        button4.backgroundColor = .systemRed
        button4.translatesAutoresizingMaskIntoConstraints = false
        
        button5.backgroundColor = .systemGreen
        button5.translatesAutoresizingMaskIntoConstraints = false
        
        button6.backgroundColor = .systemGray
        button6.translatesAutoresizingMaskIntoConstraints = false
        
        let horizontalStack2 = ButtonsStackView(arrangedSubviews: [
            button4,
            button5,
            button6
        ])
        
        
        let button7 = CustomButtonVC1(frame: .zero, title: "btn7")
        let button8 = CustomButtonVC1(frame: .zero, title: "btn8")
        let button9 = CustomButtonVC1(frame: .zero, title: "btn9")
        
        button7.backgroundColor = .systemOrange
        button7.translatesAutoresizingMaskIntoConstraints = false
        
        button8.backgroundColor = .systemIndigo
        button8.translatesAutoresizingMaskIntoConstraints = false
        
        button9.backgroundColor = .systemTeal
        button9.translatesAutoresizingMaskIntoConstraints = false
        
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
        self.alignment = .fill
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
