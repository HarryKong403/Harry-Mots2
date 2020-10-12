//
//  Question0VC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/9/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question0VC: QuestionBaseVC {
    
    // MARK: - Properties
    fileprivate let upperContainerView = UIView()
    fileprivate let bottomContainerView = UIView()
    fileprivate let imageView0: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.backgroundColor = .systemYellow
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUpperContainerView()
        setupImageView()
        setupBottomContainerView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setImage_(imageView: imageView0)
    }
    
    // MARK: - Setup UI
    
    fileprivate func setupImageView() {
        
        view.addSubview(imageView0)
        NSLayoutConstraint.activate([
            
            imageView0.topAnchor.constraint(equalTo: upperContainerView.bottomAnchor, constant: 20),
            imageView0.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 50),
            imageView0.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -50),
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
            bottomContainerView.topAnchor.constraint(equalTo: imageView0.bottomAnchor, constant: 20),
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

