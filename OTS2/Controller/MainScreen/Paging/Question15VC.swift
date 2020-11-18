//
//  Question15VC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/9/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question15VC: QuestionBaseVC {
    
    // MARK: - properties
    fileprivate let upperContainerView = UIView()
    fileprivate let bottomContainerView = UIView()
    fileprivate let imageView15: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 400).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 400).isActive = true
        return imageView
    }()
    
    fileprivate let hiddenImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 700).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 700).isActive = true
        return imageView
    }()
    
    fileprivate let button1 = VC2Buttons(frame: .zero, tag: 1, width: 130)
    fileprivate let button2 = VC2Buttons(frame: .zero, tag: 2, width: 130)
    fileprivate let button3 = VC2Buttons(frame: .zero, tag: 3, width: 130)
    fileprivate let button4 = VC2Buttons(frame: .zero, tag: 4, width: 130)
    fileprivate let button5 = VC2Buttons(frame: .zero, tag: 5, width: 130)
    fileprivate let tapButton = Button7VC(frame: .zero, title: "Show picture only", sizeFont: 14, tagButton: 0)
    fileprivate let goBackButton: UIButton = {
       let button = UIButton()
        button.setImage(#imageLiteral(resourceName: "SLPS_GoBack").withRenderingMode(.alwaysOriginal), for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        return button
    }()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUpperContainerView()
        setupImageViews()
        setupButtons()
        setupBottomContainerView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setImage_(imageView: imageView15)
        hiddenImageView.image = imageView15.image
        loadButtons(num_of_buttons: 9)
        goBackButton.isHidden = true
        textview?.speak_automatically = false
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
    
    fileprivate func setupImageViews() {
        
        view.addSubview(imageView15)
        view.addSubview(hiddenImageView)
        view.addSubview(goBackButton)
        
        NSLayoutConstraint.activate([
            imageView15.topAnchor.constraint(equalTo: upperContainerView.topAnchor, constant: 0),
            imageView15.centerXAnchor.constraint(equalTo: upperContainerView.centerXAnchor),
            hiddenImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 0),
            hiddenImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            goBackButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            goBackButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -12)
        ])
    }
    
    fileprivate func setupButtons() {
        
        let horizontalStack = UIStackView(arrangedSubviews: [
            button1,
            button2,
            button3,
            button4,
            button5
        ])
        
        horizontalStack.axis = .horizontal
        horizontalStack.spacing = 0
        horizontalStack.alignment = .center
        horizontalStack.distribution = .fillEqually
        
        view.addSubview(horizontalStack)
        view.addSubview(tapButton)
        
        NSLayoutConstraint.activate([
            horizontalStack.topAnchor.constraint(equalTo: imageView15.bottomAnchor, constant: 8),
            horizontalStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            horizontalStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            tapButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
        ])
        
        tapButton.addTarget(self, action: #selector(handleTapButton), for: .touchUpInside)
        goBackButton.addTarget(self, action: #selector(handleGoBackButton), for: .touchUpInside)
    }
    
    fileprivate func setupBottomContainerView() {
        
        bottomContainerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bottomContainerView)
        NSLayoutConstraint.activate([
            bottomContainerView.topAnchor.constraint(equalTo: tapButton.topAnchor, constant: 12),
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
    
    // MARK: - @objc func
    @objc fileprivate func handleTapButton() {
        
        self.navigationController?.isNavigationBarHidden = true
        self.tabBarController?.tabBar.isHidden = true
        upperContainerView.isHidden = true
        bottomContainerView.isHidden = true
        
        setSwipeGesture(value: false)
        
        hideButtons()
        tapButton.isHidden = true
        textview?.speakWithTSId()
        goBackButton.isHidden = false
        balloonCount = 0
    }
    
    @objc fileprivate func handleGoBackButton() {
        
        self.navigationController?.isNavigationBarHidden = false
        self.tabBarController?.tabBar.isHidden = false
        upperContainerView.isHidden = false
        bottomContainerView.isHidden = false
        
        balloonCount = 0
        imageView15.isUserInteractionEnabled = false
        hiddenImageView.isHidden = true
        imageView15.isHidden = false
        
        setSwipeGesture(value: true)
        goBackButton.isHidden = true
        tapButton.isHidden = false
    }
    
    func hideButtons() {
        // initialize buttons
        for i in 1...question.buttons.count {
            if let button = self.view.viewWithTag(i) as? UIButton {
                button.isHidden = true
            }
        }
    }
}

