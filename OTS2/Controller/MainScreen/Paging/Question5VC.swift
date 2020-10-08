//
//  Question5VC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/5/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question5VC: QuestionBaseVC {
    
    fileprivate let upperContainerView = UIView()
    fileprivate var buttons = [UIButton]()
    fileprivate let bottomContainerView = UIView()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        checkMarkFactory_ = CheckMarkNumberFactory()
        
        setupUpperContainerView()
        setup9Button()
        setupBottomContainerView()
    }
    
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
        
         let button1 = UIButton(type: .system)
         let button2 = UIButton(type: .system)
         let button3 = UIButton(type: .system)
        
        button1.setTitle("btn 1", for: .normal)
        button1.backgroundColor = .systemYellow
        button1.translatesAutoresizingMaskIntoConstraints = false
        
        button2.setTitle("btn 2", for: .normal)
        button2.backgroundColor = .systemPink
        button2.translatesAutoresizingMaskIntoConstraints = false
        
        button3.setTitle("btn 3", for: .normal)
        button3.backgroundColor = .systemTeal
        button3.translatesAutoresizingMaskIntoConstraints = false
        
        let horizontalStack1 = ButtonsStackView(arrangedSubviews: [
            button1,
            button2,
            button3
        ])
        
        buttons.append(button1)
        buttons.append(button2)
        buttons.append(button3)
        horizontalStack1.translatesAutoresizingMaskIntoConstraints = false
        
         let button4 = UIButton(type: .system)
         let button5 = UIButton(type: .system)
         let button6 = UIButton(type: .system)
        
        button4.setTitle("btn 4", for: .normal)
        button4.backgroundColor = .systemRed
        button4.translatesAutoresizingMaskIntoConstraints = false
        
        button5.setTitle("btn 5", for: .normal)
        button5.backgroundColor = .systemGreen
        button5.translatesAutoresizingMaskIntoConstraints = false
        
        button6.setTitle("btn 6", for: .normal)
        button6.backgroundColor = .systemGray
        button6.translatesAutoresizingMaskIntoConstraints = false
        
        let horizontalStack2 = ButtonsStackView(arrangedSubviews: [
            button4,
            button5,
            button6
        ])
        
        buttons.append(button4)
        buttons.append(button5)
        buttons.append(button6)
        
         let button7 = UIButton(type: .system)
         let button8 = UIButton(type: .system)
         let button9 = UIButton(type: .system)
        
        button7.setTitle("btn 7", for: .normal)
        button7.backgroundColor = .systemOrange
        button7.translatesAutoresizingMaskIntoConstraints = false
        
        button8.setTitle("btn 8", for: .normal)
        button8.backgroundColor = .systemIndigo
        button8.translatesAutoresizingMaskIntoConstraints = false
        
        button9.setTitle("btn 9", for: .normal)
        button9.backgroundColor = .systemTeal
        button9.translatesAutoresizingMaskIntoConstraints = false
        
        let horizontalStack3 = ButtonsStackView(arrangedSubviews: [
            button7,
            button8,
            button9
        ])
        
        buttons.append(button7)
        buttons.append(button8)
        buttons.append(button9)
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
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadButtons(num_of_buttons: buttons.count)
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
    override var intrinsicContentSize: CGSize {
        return CGSize(width: 100, height: 100)
    }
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
