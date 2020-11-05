//
//  Question9VC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/9/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question9VC: QuestionBaseVC {
    
    fileprivate let upperContainerView = UIView()
    fileprivate let bottomContainerView = UIView()
    
    fileprivate let imageView9: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 500).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 500).isActive = true
        return imageView
    }()
    
    fileprivate let button1: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 1
        return button
    }()
    
    fileprivate let button2: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 2
        return button
    }()
    
    fileprivate let button3: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 3
        return button
    }()
    
    
    
    fileprivate var verticalStackView = UIStackView()
    
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUpperContainerView()
        setupImageView()
        setupButtons()
        setupBottomContainerView()

    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setImage_(imageView: imageView9)
        loadButtons(num_of_buttons: 3)
    }
    
    
    // MARK: - Setup UI
    fileprivate func setupButtons() {
        
        verticalStackView = UIStackView(arrangedSubviews: [
            button1,
            button2,
            button3
        ])
        
        view.addSubview(verticalStackView)
        verticalStackView.translatesAutoresizingMaskIntoConstraints = false
        verticalStackView.axis = .horizontal
        verticalStackView.alignment = .center
        verticalStackView.distribution = .fillEqually
        verticalStackView.spacing = 15
        NSLayoutConstraint.activate([
            verticalStackView.topAnchor.constraint(equalTo: imageView9.bottomAnchor, constant: 25),
            verticalStackView.centerXAnchor.constraint(equalTo: imageView9.centerXAnchor, constant: 0)
        ])
        
    }
    
    
    fileprivate func setupImageView() {
        
        view.addSubview(imageView9)
        NSLayoutConstraint.activate([
            imageView9.topAnchor.constraint(equalTo: upperContainerView.bottomAnchor, constant: 0),
            imageView9.centerXAnchor.constraint(equalTo: upperContainerView.centerXAnchor, constant: 0)
        ])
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
    
    fileprivate func setupBottomContainerView() {
        
        bottomContainerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bottomContainerView)
        NSLayoutConstraint.activate([
            
            bottomContainerView.topAnchor.constraint(equalTo: verticalStackView.bottomAnchor, constant: 8),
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
    
    }
    
}
