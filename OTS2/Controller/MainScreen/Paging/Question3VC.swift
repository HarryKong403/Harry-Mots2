//
//  Question3ViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/2/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question3VC: QuestionBaseVC {

    // MARK: - Properties
    
    fileprivate lazy var tableView3: UITableView = {
        var tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        return tableView
    }()
    
    fileprivate var imageView3: UIImageView = {
        var imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.backgroundColor = .systemIndigo
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 315).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 315).isActive = true
        return imageView
    }()
    
    var dataSource = TableViewDataSource()
    
    fileprivate let upperContainerView = UIView()
    fileprivate let bottomContainerView = UIView()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUpperContainerView()
        setupImageView()
        setupTableView()
        setupBottomContainerView()
        tableView3.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        tableView3.isScrollEnabled = false
        tableView3.delegate = dataSource
        tableView3.dataSource = dataSource
//        self.view.sendSubviewToBack(tableView3)
//        self.view.bringSubviewToFront(imageView3)
        
        dataSource.question = question
        
   
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        textview?.speak_automatically = false
        setImage_(imageView: imageView3)
        
    }
    
    
    fileprivate func setupTableView() {
        
        view.addSubview(tableView3)
        
        NSLayoutConstraint.activate([
            tableView3.topAnchor.constraint(equalTo: imageView3.bottomAnchor, constant: 8),
            tableView3.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tableView3.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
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
            instructionVC.view.topAnchor.constraint(equalTo: upperContainerView.safeAreaLayoutGuide.topAnchor, constant: 0),
            instructionVC.view.leadingAnchor.constraint(equalTo: upperContainerView.leadingAnchor, constant: 0),
            instructionVC.view.trailingAnchor.constraint(equalTo: upperContainerView.trailingAnchor, constant: 0),
            instructionVC.view.bottomAnchor.constraint(equalTo: upperContainerView.bottomAnchor, constant: 0)
        ])
        instructionVC.didMove(toParent: self)
    }
    
    fileprivate func setupImageView() {
        view.addSubview(imageView3)
        NSLayoutConstraint.activate([
            
            imageView3.topAnchor.constraint(equalTo: upperContainerView.bottomAnchor, constant: 25),
            imageView3.centerXAnchor.constraint(equalTo: upperContainerView.centerXAnchor, constant: 0)
        ])
    }
    
    fileprivate func setupBottomContainerView() {
        
        bottomContainerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bottomContainerView)
        NSLayoutConstraint.activate([
            bottomContainerView.topAnchor.constraint(equalTo: tableView3.bottomAnchor, constant: 0),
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
