//
//  Question16VC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/9/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question16VC: QuestionBaseVC {
    
    // MARK: - properties
    fileprivate let upperContainerView = UIView()
    fileprivate let bottomContainerView = UIView()
    fileprivate let imageView16: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.backgroundColor = .systemBlue
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 300).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 300).isActive = true
        return imageView
    }()
    
    fileprivate let hiddenImageview: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.backgroundColor = .systemBlue
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 700).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 700).isActive = true
        return imageView
    }()
    
    fileprivate let button1 = VC2Buttons(frame: .zero, tag: 1, width: 100)
    fileprivate let button2 = VC2Buttons(frame: .zero, tag: 2, width: 100)
    fileprivate let button3 = VC2Buttons(frame: .zero, tag: 3, width: 100)
    fileprivate let button4 = VC2Buttons(frame: .zero, tag: 4, width: 100)
    fileprivate let button5 = VC2Buttons(frame: .zero, tag: 5, width: 100)
    fileprivate let button6 = VC2Buttons(frame: .zero, tag: 6, width: 100)
    fileprivate let button7 = VC2Buttons(frame: .zero, tag: 7, width: 100)
    fileprivate let button8 = VC2Buttons(frame: .zero, tag: 8, width: 100)
    fileprivate let button9 = VC2Buttons(frame: .zero, tag: 9, width: 100)
    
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
        setupImageviews()
        setupButtons()
        setupBottomContainerView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setImage_(imageView: imageView16)
        hiddenImageview.image = imageView16.image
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
    
    fileprivate func setupImageviews() {
        
        view.addSubview(imageView16)
        view.addSubview(hiddenImageview)
        NSLayoutConstraint.activate([
            imageView16.topAnchor.constraint(equalTo: upperContainerView.bottomAnchor, constant: 25),
            imageView16.centerXAnchor.constraint(equalTo: upperContainerView.centerXAnchor),
            hiddenImageview.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            hiddenImageview.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    
        hiddenImageview.isHidden = true
        
        if question.max_selection != 1 {
            checkMarkFactory_ = CheckMarkNumberFactory()
        }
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
        view.addSubview(tapButton)
        view.addSubview(goBackButton)
        
        button1.backgroundColor = .systemPink
        button2.backgroundColor = .systemGreen
        button3.backgroundColor = .systemBlue
        button4.backgroundColor = .systemRed
        button5.backgroundColor = .systemYellow
        button6.backgroundColor = .systemIndigo
        button7.backgroundColor = .systemTeal
        button8.backgroundColor = .systemOrange
        button9.backgroundColor = .systemPurple
        
        NSLayoutConstraint.activate([
            button1.trailingAnchor.constraint(equalTo: imageView16.leadingAnchor, constant: -8),
            button1.topAnchor.constraint(equalTo: imageView16.topAnchor, constant: 0),
            button2.trailingAnchor.constraint(equalTo: imageView16.leadingAnchor, constant: -8),
            button2.topAnchor.constraint(equalTo: button1.bottomAnchor, constant: 15),
            button3.topAnchor.constraint(equalTo: imageView16.bottomAnchor, constant: 15),
            button3.leadingAnchor.constraint(equalTo: button2.leadingAnchor, constant: 0),
            button4.topAnchor.constraint(equalTo: imageView16.bottomAnchor, constant: 15),
            button4.leadingAnchor.constraint(equalTo: button3.trailingAnchor, constant: 8),
            button5.topAnchor.constraint(equalTo: imageView16.bottomAnchor, constant: 15),
            button5.leadingAnchor.constraint(equalTo: button4.trailingAnchor, constant: 8),
            button6.topAnchor.constraint(equalTo: imageView16.bottomAnchor, constant: 15),
            button6.leadingAnchor.constraint(equalTo: button5.trailingAnchor, constant: 8),
            button7.topAnchor.constraint(equalTo: imageView16.bottomAnchor, constant: 15),
            button7.leadingAnchor.constraint(equalTo: button6.trailingAnchor, constant: 8),
            button8.topAnchor.constraint(equalTo: imageView16.topAnchor, constant: 0),
            button8.leadingAnchor.constraint(equalTo: imageView16.trailingAnchor, constant: 8),
            button9.topAnchor.constraint(equalTo: button8.bottomAnchor, constant: 15),
            button9.leadingAnchor.constraint(equalTo: imageView16.trailingAnchor, constant: 9),
            tapButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            goBackButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            goBackButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -12)
        ])
        
        tapButton.addTarget(self, action: #selector(handleTapButton), for: .touchUpInside)
        goBackButton.addTarget(self, action: #selector(handleGoBackButton), for: .touchUpInside)
    }
    
    fileprivate func setupBottomContainerView() {
        
        bottomContainerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bottomContainerView)
        NSLayoutConstraint.activate([
            bottomContainerView.topAnchor.constraint(equalTo: tapButton.bottomAnchor, constant: 12),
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
    
    // MARK: - @objc func's
    @objc fileprivate func handleTapButton() {
        
        self.navigationController?.isNavigationBarHidden = true
        self.tabBarController?.tabBar.isHidden = true
        upperContainerView.isHidden = true
        bottomContainerView.isHidden = true
        
        hiddenImageview.isHidden = false
        imageView16.isHidden = true
        
        setSwipeGesture(value: false)
        
        hideButtons()
        
        tapButton.isHidden = true
        goBackButton.isHidden = false
        textview?.speakWithTSId()
        
        balloonCount = 0
    }
    
    @objc fileprivate func handleGoBackButton() {
        
        self.navigationController?.isNavigationBarHidden = false
        self.tabBarController?.tabBar.isHidden = false
        upperContainerView.isHidden = false
        bottomContainerView.isHidden = false
        
        imageView16.isUserInteractionEnabled = false
        hiddenImageview.isHidden = true
        imageView16.isHidden = false
        
        setSwipeGesture(value: true)
        showButtons()
        
        tapButton.isHidden = false
        goBackButton.isHidden = true
        balloonCount = 0
    }
    
    fileprivate func hideButtons() {
        
        if question.buttons.count != 0 {
            for i in 1...question.buttons.count {
                if let button = self.view.viewWithTag(i) as? UIButton {
                    button.isHidden = true
                }
            }
        }
    }
    
    fileprivate func showButtons() {
        if question.buttons.count != 0 {
            for i in 1...question.buttons.count {
                if let button = self.view.viewWithTag(i) as? UIButton {
                    button.isHidden = false
                }
            }
        }
    }
}

