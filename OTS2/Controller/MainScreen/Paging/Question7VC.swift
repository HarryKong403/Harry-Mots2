//
//  Question7VC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/9/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question7VC: QuestionBaseVC {
    
    // MARK: - properties
    fileprivate let upperContainerView = UIView()
    fileprivate let bottomContainerView = UIView()
    fileprivate let hiddenImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 700).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 700).isActive = true
        return imageView
    }()
    
    fileprivate let imageView7: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 400).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 400).isActive = true
        return imageView
    }()
    
    fileprivate let hiddenButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Hidden", for: .normal)
        button.tag = 0
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .heavy)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    fileprivate let subscriptionButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Subscription", for: .normal)
        button.tag = 1
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .heavy)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    fileprivate let omissionButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Omission", for: .normal)
        button.tag = 2
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .heavy)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    fileprivate let distortionButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Distorstion", for: .normal)
        button.tag = 3
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .heavy)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    fileprivate let tapButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Tap here to show picture only", for: .normal)
        button.tag = 4
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .heavy)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    fileprivate let goBackButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(#imageLiteral(resourceName: "GoBack").withRenderingMode(.alwaysOriginal), for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        return button
    }()
    
    fileprivate let wordLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.widthAnchor.constraint(equalToConstant: 650).isActive = true
        label.heightAnchor.constraint(equalToConstant: 100).isActive = true
        return label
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
        
        textview?.speak_automatically = false
        setImage_(imageView: imageView7)
        wordLabel.isOpaque = false
        wordLabel.backgroundColor = UIColor.clear
        hiddenImageView.image = imageView7.image

        if !(question.buttons.isEmpty) {
            
            let html = """
            <html lang="en">

            <body>
              <center>
                <p style="font-family:Gill Sans;
                          font-size:75px;
                          font-weight:lighter">
                  \(question.buttons[0].picture)</p>
              </center>
            </body>

            </html>
            """
            
            let htmlData = Data(html.utf8)

            if let attributedHtmlString = try? NSAttributedString(data: htmlData, options: [.documentType: NSAttributedString.DocumentType.html], documentAttributes: nil) {
                wordLabel.attributedText = attributedHtmlString
            }
        }
        
        loadButtons(num_of_buttons: 4)

        // hide button 1
        if let button = self.view.viewWithTag(1) as? UIButton {
            button.isHidden = true
        }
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
        
        view.addSubview(hiddenImageView)
        view.addSubview(imageView7)
        
        NSLayoutConstraint.activate([
            hiddenImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            hiddenImageView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            imageView7.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            imageView7.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    fileprivate func setupButtons() {
        view.addSubview(hiddenButton)
        view.addSubview(subscriptionButton)
        view.addSubview(omissionButton)
        view.addSubview(distortionButton)
        view.addSubview(tapButton)
        view.addSubview(goBackButton)
        view.addSubview(wordLabel)
        
        NSLayoutConstraint.activate([
            hiddenButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            hiddenButton.topAnchor.constraint(equalTo: view.topAnchor, constant: 300),
            subscriptionButton.topAnchor.constraint(equalTo: imageView7.topAnchor),
            subscriptionButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            omissionButton.topAnchor.constraint(equalTo: subscriptionButton.bottomAnchor, constant: 30),
            omissionButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            distortionButton.topAnchor.constraint(equalTo: omissionButton.bottomAnchor, constant: 30),
            distortionButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tapButton.topAnchor.constraint(equalTo: imageView7.bottomAnchor, constant: 12),
            tapButton.centerXAnchor.constraint(equalTo: imageView7.centerXAnchor),
            goBackButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            goBackButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -12),
            wordLabel.topAnchor.constraint(equalTo: tapButton.bottomAnchor, constant: 8),
            wordLabel.centerXAnchor.constraint(equalTo: tapButton.centerXAnchor)
        ])
        
        goBackButton.isHidden = true
        checkMarkFactory_ = CheckMarkXFactory()
        hiddenImageView.isHidden = true
        goBackButton.addTarget(self, action: #selector(handleGoBackButton), for: .touchUpInside)
        hiddenButton.addTarget(self, action: #selector(handleHiddenButton), for: .touchUpInside)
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
    
    @objc func handleGoBackButton() {
        self.navigationController?.isNavigationBarHidden = false
        self.tabBarController?.tabBar.isHidden = false
        upperContainerView.isHidden = false
        bottomContainerView.isHidden = false
        wordLabel.isHidden = false
        
        setSwipeGesture(value: true)
        for i in [ 2, 3, 4] {
            if let button = self.view.viewWithTag(i) as? UIButton {
                button.isHidden = false
            }
            
            hiddenButton.isHidden = false
            hiddenImageView.isHidden = true
            goBackButton.isHidden = true
            imageView7.isHidden = false
        }
    }
    
    @objc func handleHiddenButton() {
        
        self.navigationController?.isNavigationBarHidden = true
        self.tabBarController?.tabBar.isHidden = true
        upperContainerView.isHidden = true
        bottomContainerView.isHidden = true
        wordLabel.isHidden = true
        
        for i in [2, 3, 4] {
            if let button = self.view.viewWithTag(i) as? UIButton {
                button.isHidden = true
                imageView7.isHidden = true
            }
        }
        
        setSwipeGesture(value: false)
        hiddenButton.isHidden = true
        hiddenImageView.isHidden = false
        goBackButton.isHidden = false
        textview?.speakWithTSId()
    }
    
    func popTipViewWasDismissedByUser(_ popTipView: SwiftPopTipView) {

        balloonCount = 0
        self.navigationController?.isNavigationBarHidden = true
        self.tabBarController?.tabBar.isHidden = true
        upperContainerView.isHidden = true
        bottomContainerView.isHidden = true
        wordLabel.isHidden = true

        for i in [2, 3, 4] {
            if let button = self.view.viewWithTag(i) as? UIButton {
                button.isHidden = true
            }
        }


        setSwipeGesture(value: false)

        goBackButton.isHidden = false
        textview?.speakWithTSId()
    }
}
