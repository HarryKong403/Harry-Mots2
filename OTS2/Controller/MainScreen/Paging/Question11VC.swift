//
//  Question11VC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/4/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question11VC: QuestionBaseVC {
    
    fileprivate let upperContainerView = UIView()
    fileprivate let bottomContainerView = UIView()
    fileprivate let imageView11: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 700).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 700).isActive = true
        return imageView
    }()
    
    fileprivate let tapHereButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Show picture only", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 17, weight: .heavy)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    var highlight: UIView? = nil
    var correctAreas = [CGRect]()
    
    fileprivate let goBackButton: UIButton = {
        let button = UIButton()
        button.setImage(#imageLiteral(resourceName: "GoBack"), for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        button.imageView?.contentMode = .scaleAspectFit
        return button
    }()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUpperContainerView()
        setupImageView11()
        setupBottomContainerView()
        setupGoBackButton()
        setupTapHereButton()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        textview?.speak_automatically = false
        setImage_(imageView: imageView11)
        goBackButton.isHidden = true
    }
    
    fileprivate func setupGoBackButton() {
        view.addSubview(goBackButton)
        NSLayoutConstraint.activate([
            goBackButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            goBackButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        ])
        
        goBackButton.addTarget(self, action: #selector(handleGoBackButton(button:)), for: .touchUpInside)
    }
    
    @objc func handleGoBackButton(button: UIButton) {
        self.navigationController?.isNavigationBarHidden = false
        self.tabBarController?.tabBar.isHidden = false
        upperContainerView.isHidden = false
        bottomContainerView.isHidden = false
        imageView11.isUserInteractionEnabled = false
        setSwipeGesture(value: true)
        goBackButton.isHidden = true
        tapHereButton.isHidden = false
    }
    
    fileprivate func setupTapHereButton() {
        
        view.addSubview(tapHereButton)
        NSLayoutConstraint.activate([
            tapHereButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            tapHereButton.bottomAnchor.constraint(equalTo: bottomContainerView.topAnchor, constant: -40)
        ])
        
        tapHereButton.addTarget(self, action: #selector(handleFullScreenImage(button:)), for: .touchUpInside)

    }
    
    
    @objc func handleFullScreenImage(button: UIButton) {
        
        if let highlight = highlight {
            highlight.removeFromSuperview()
        }
        
        loadCorrectArea()
        self.navigationController?.isNavigationBarHidden = true
        self.tabBarController?.tabBar.isHidden = true
        upperContainerView.isHidden = true
        bottomContainerView.isHidden = true
        goBackButton.isHidden = false
        tapHereButton.isHidden = true
        setSwipeGesture(value: false)
        imageView11.isUserInteractionEnabled = true
        
        textview?.speakWithTSId()
    }
    
    func loadCorrectArea() {
        correctAreas = [CGRect]()

        // print("image width = \(image.frame.width)")
        // print("image height = \(image.frame.height)")

        for i in (0 ..< question.buttons.count) {

            let aaa = question.buttons[i].description
            let bbb = aaa.components(separatedBy: ",")
            
            // (x1, y1, x2, y2)
            if bbb.count == 4 {
                
                let x1 = atof(bbb[0])
                let y1 = atof(bbb[1])
                let x2 = atof(bbb[2])
                let y2 = atof(bbb[3])
                
                if x1 != 0 && x2 != 0 && y1 != 0 && y2 != 0 {
                    let width = abs(x2 - x1)
                    let height = abs(y2 - y1)
//                    print ("width = ", width)
//                    print ("height = ", height)
                    
                    let rect = CGRect(x: x1, y: y1, width: width + 0.1 , height: height + 0.1)
//                    print ("x = ", x1)
//                    print ("y = ", y1)
                    
                    correctAreas.append(rect)
                } else {
                    
                }
            }
        }
    }
    
    fileprivate func setupImageView11() {
        
        view.addSubview(imageView11)
        NSLayoutConstraint.activate([
            imageView11.topAnchor.constraint(equalTo: upperContainerView.bottomAnchor, constant: 8),
            imageView11.centerXAnchor.constraint(equalTo: upperContainerView.centerXAnchor, constant: 0)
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
            bottomContainerView.topAnchor.constraint(equalTo: imageView11.bottomAnchor, constant: 8),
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
