//
//  Question14VC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/9/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question14VC: QuestionBaseVC {
    
    // MARK: - properties
    fileprivate let upperContainerView = UIView()
    fileprivate let bottomContainerView = UIView()
    
    fileprivate let imageView14: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 400).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 400).isActive = true
        return imageView
    }()
    
    fileprivate let button1 = VC2Buttons(frame: .zero, tag: 1, width: 80)
    fileprivate let button2 = VC2Buttons(frame: .zero, tag: 2, width: 80)
    fileprivate let button3 = VC2Buttons(frame: .zero, tag: 3, width: 80)
    fileprivate let button4 = VC2Buttons(frame: .zero, tag: 4, width: 80)
    fileprivate let button5 = VC2Buttons(frame: .zero, tag: 5, width: 80)
    fileprivate let button6 = VC2Buttons(frame: .zero, tag: 6, width: 80)
    fileprivate let button7 = VC2Buttons(frame: .zero, tag: 7, width: 80)
    fileprivate let button8 = VC2Buttons(frame: .zero, tag: 8, width: 80)
    fileprivate let button9 = VC2Buttons(frame: .zero, tag: 9, width: 80)
    fileprivate let button10 = VC2Buttons(frame: .zero, tag: 10, width: 80)
    fileprivate let button11 = VC2Buttons(frame: .zero, tag: 11, width: 80)
    fileprivate let button12 = VC2Buttons(frame: .zero, tag: 12, width: 80)
    fileprivate let button13 = VC2Buttons(frame: .zero, tag: 13, width: 80)
    fileprivate let button14 = VC2Buttons(frame: .zero, tag: 14, width: 80)
    fileprivate let button15 = VC2Buttons(frame: .zero, tag: 15, width: 80)
    
    fileprivate var verticalStack = UIStackView()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        checkMarkFactory_ = CheckMarkXFactory()
        setupUpperContainerView()
        setupImageView()
        setupButtons()
        setupBottomContainerView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setImage_(imageView: imageView14)
        loadButtons(num_of_buttons: 15)
    }
    
    
    // MARK: - Setup UI
    fileprivate func setupUpperContainerView() {
        
        // Add Container
        upperContainerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(upperContainerView)
        NSLayoutConstraint.activate([
            upperContainerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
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
            instructionVC.view.topAnchor.constraint(equalTo: upperContainerView.safeAreaLayoutGuide.topAnchor, constant: 0),
            instructionVC.view.leadingAnchor.constraint(equalTo: upperContainerView.leadingAnchor, constant: 0),
            instructionVC.view.trailingAnchor.constraint(equalTo: upperContainerView.trailingAnchor, constant: 0),
            instructionVC.view.bottomAnchor.constraint(equalTo: upperContainerView.bottomAnchor, constant: 0)
        ])
        instructionVC.didMove(toParent: self)
    }
    
    fileprivate func setupImageView() {
        
        view.addSubview(imageView14)
        NSLayoutConstraint.activate([
            imageView14.topAnchor.constraint(equalTo: upperContainerView.bottomAnchor, constant: 8),
            imageView14.centerXAnchor.constraint(equalTo: upperContainerView.centerXAnchor, constant: 0)
        ])
    }
    
    fileprivate func setupButtons() {
        
        button1.backgroundColor = .brown
        button2.backgroundColor = .gray
        button3.backgroundColor = .brown
        button4.backgroundColor = .gray
        button5.backgroundColor = .brown
       
        let horizontalStack1 = UIStackView(arrangedSubviews: [
            button1,
            button2,
            button3,
            button4,
            button5
        ])
       
        horizontalStack1.axis = .horizontal
        horizontalStack1.spacing = 0
        horizontalStack1.alignment = .center
        horizontalStack1.distribution = .fillEqually
        
        let horizontalStack2 = UIStackView(arrangedSubviews: [
            button6,
            button7,
            button8,
            button9,
            button10
        ])
        
        horizontalStack2.axis = .horizontal
        horizontalStack2.spacing = 0
        horizontalStack2.alignment = .center
        horizontalStack2.distribution = .fillEqually
        
        button6.backgroundColor = .gray
        button7.backgroundColor = .brown
        button8.backgroundColor = .gray
        button9.backgroundColor = .brown
        button10.backgroundColor = .gray
        
        let horizontalStack3 = UIStackView(arrangedSubviews: [
            button11,
            button12,
            button13,
            button14,
            button15
        ])
        
        horizontalStack3.axis = .horizontal
        horizontalStack3.spacing = 0
        horizontalStack3.alignment = .center
        horizontalStack3.distribution = .fillEqually
        
        button11.backgroundColor = .brown
        button12.backgroundColor = .gray
        button13.backgroundColor = .brown
        button14.backgroundColor = .gray
        button15.backgroundColor = .brown
        
        verticalStack = UIStackView(arrangedSubviews: [
            horizontalStack1,
            horizontalStack2,
            horizontalStack3
        ])
        
        verticalStack.axis = .vertical
        verticalStack.spacing = 0
        verticalStack.alignment = .fill
        verticalStack.distribution = .fill
        
        verticalStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(verticalStack)
        NSLayoutConstraint.activate([
            verticalStack.topAnchor.constraint(equalTo: imageView14.bottomAnchor, constant: 8),
            verticalStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            verticalStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12)
        ])
    }
    
    fileprivate func setupBottomContainerView() {
        
        bottomContainerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bottomContainerView)
        NSLayoutConstraint.activate([
//            bottomContainerView.topAnchor.constraint(equalTo: verticalStack.bottomAnchor, constant: 8),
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
