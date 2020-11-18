//
//  Question12VC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/9/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question12VC: QuestionBaseVC {
    
    // MARK: - properties
    fileprivate let upperContainerView = UIView()
    fileprivate let bottomContainerView = UIView()
    fileprivate let wordLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 65, weight: .medium)
        label.textAlignment = .center
        return label
    }()
    
    fileprivate let button1 = Button7VC(frame: .zero, title: "1", tagButton: 1)
    fileprivate let button2 = Button7VC(frame: .zero, title: "2", tagButton: 2)
    fileprivate let button3 = Button7VC(frame: .zero, title: "3", tagButton: 3)
    fileprivate let button4 = Button7VC(frame: .zero, title: "4", tagButton: 4)
    fileprivate let button5 = Button7VC(frame: .zero, title: "5", tagButton: 5)
    fileprivate let button6 = Button7VC(frame: .zero, title: "6", tagButton: 6)
    fileprivate let button7 = Button7VC(frame: .zero, title: "7", tagButton: 7)
    fileprivate let button8 = Button7VC(frame: .zero, title: "8", tagButton: 8)
    fileprivate let button9 = Button7VC(frame: .zero, title: "9", tagButton: 9)
    
   
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        checkMarkFactory_ = CheckMarkXFactory()

        setupUpperContainerView()
        setupLabel()
        setupButtons()
        setupBottomContainerView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        var numbers:[String] = [String]()

        switch(question.image) {
        case "four":
            numbers.append(random())
            numbers.append(random())
            numbers.append(random())
            numbers.append(random())
        case "five":
            numbers.append(random())
            numbers.append(random())
            numbers.append(random())
            numbers.append(random())
            numbers.append(random())
        default:
            numbers.append(random())
            numbers.append(random())
            numbers.append(random())
            numbers.append(random())
            numbers.append(random())
            numbers.append(random())
        }

        let string:String = numbers.joined(separator: " - ")
        wordLabel.text = "\(string)"
        textview?.tts_script2 = "\(string)"
        
        loadButtons(num_of_buttons: 9)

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
    
    fileprivate func setupLabel() {
        
        view.addSubview(wordLabel)
        NSLayoutConstraint.activate([
            wordLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            wordLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    var horizontalStack = UIStackView()
    
    fileprivate func setupButtons() {
        
         horizontalStack = UIStackView(arrangedSubviews: [
            button1,
            button2,
            button3,
            button4,
            button5,
            button6,
            button7,
            button8,
            button9
        ])
        
        horizontalStack.axis = .horizontal
        horizontalStack.spacing = 0
        horizontalStack.alignment = .center
        horizontalStack.distribution = .fillEqually
        
        view.addSubview(horizontalStack)
        
        horizontalStack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            horizontalStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            horizontalStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12)
        ])
    }
    
    fileprivate func setupBottomContainerView() {
        
        bottomContainerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bottomContainerView)
        NSLayoutConstraint.activate([
            bottomContainerView.topAnchor.constraint(equalTo: horizontalStack.bottomAnchor),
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
    
    // MARK: - Random Questions
    func random() -> String {
        return String(arc4random_uniform(9) + 1)
    }
    
}
