//
//  Question1VC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/5/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question1VC: QuestionBaseVC {
    
    fileprivate let upperContainerView = UIView()
    fileprivate let bottomContainerView = UIView()
    
    fileprivate let imageView1: UIImageView = {
       let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 300).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 300).isActive = true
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
    
    fileprivate let button4: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 4
        return button
    }()
    
    fileprivate let button5: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 5
        return button
    }()
    
    fileprivate let button6: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 6
        return button
    }()
    
    fileprivate let button7: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 7
        return button
    }()
    
    fileprivate let button8: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 8
        return button
    }()
    
    fileprivate let button9: UIButton = {
        let button = CustomButtonVC1(type: .system)
        button.tag = 9
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUpperContainerView()
        setupBottomContainerView()
        setupImageView()
        setupButtons()
        if question.max_selection != 1 {
            checkMarkFactory_ = CheckMarkNumberFactory()
        }
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setImage_(imageView: imageView1)
        loadButtons(num_of_buttons: 9)
    }
    
    fileprivate func setupButtons() {
        
        view.addSubview(button1)
        view.addSubview(button2)
        view.addSubview(button3)
        view.addSubview(button4)
        view.addSubview(button5)
        view.addSubview(button6)
        view.addSubview(button7)
        view.addSubview(button8)
        view.addSubview(button9)
        
        NSLayoutConstraint.activate([
            button1.trailingAnchor.constraint(equalTo: imageView1.leadingAnchor, constant: -8),
            button1.topAnchor.constraint(equalTo: imageView1.topAnchor, constant: 0),
            button2.trailingAnchor.constraint(equalTo: imageView1.leadingAnchor, constant: -8),
            button2.topAnchor.constraint(equalTo: button1.bottomAnchor, constant: 15),
            button3.topAnchor.constraint(equalTo: imageView1.bottomAnchor, constant: 15),
            button3.leadingAnchor.constraint(equalTo: button2.leadingAnchor, constant: 0),
            button4.topAnchor.constraint(equalTo: imageView1.bottomAnchor, constant: 15),
            button4.leadingAnchor.constraint(equalTo: button3.trailingAnchor, constant: 8),
            button5.topAnchor.constraint(equalTo: imageView1.bottomAnchor, constant: 15),
            button5.leadingAnchor.constraint(equalTo: button4.trailingAnchor, constant: 8),
            button6.topAnchor.constraint(equalTo: imageView1.bottomAnchor, constant: 15),
            button6.leadingAnchor.constraint(equalTo: button5.trailingAnchor, constant: 8),
            button7.topAnchor.constraint(equalTo: imageView1.bottomAnchor, constant: 15),
            button7.leadingAnchor.constraint(equalTo: button6.trailingAnchor, constant: 8),
            button8.topAnchor.constraint(equalTo: imageView1.topAnchor, constant: 0),
            button8.leadingAnchor.constraint(equalTo: imageView1.trailingAnchor, constant: 8),
            button9.topAnchor.constraint(equalTo: button8.bottomAnchor, constant: 15),
            button9.leadingAnchor.constraint(equalTo: imageView1.trailingAnchor, constant: 9)
        ])
        
    }
    fileprivate func setupImageView() {
        
        view.addSubview(imageView1)
        NSLayoutConstraint.activate([
            imageView1.topAnchor.constraint(equalTo: upperContainerView.bottomAnchor, constant: 15),
            imageView1.centerXAnchor.constraint(equalTo: upperContainerView.centerXAnchor, constant: 0)
        ])
    }
    
    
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


class CustomButtonVC1: UIButton {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.layer.cornerRadius = 5
        self.clipsToBounds = true
        self.layer.borderWidth = 0.5
        self.layer.borderColor = UIColor.systemBlue.cgColor
        self.translatesAutoresizingMaskIntoConstraints = false
        self.imageView?.contentMode = .scaleAspectFit
        self.widthAnchor.constraint(equalToConstant: 100).isActive = true
        self.heightAnchor.constraint(equalToConstant: 100).isActive = true
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override var intrinsicContentSize: CGSize {
        return .init(width: 100, height: 100)
    }
}
