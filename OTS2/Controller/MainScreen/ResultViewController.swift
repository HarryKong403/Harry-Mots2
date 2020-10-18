//
//  ResultViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/17/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import MessageUI
import SVProgressHUD

class ResultViewController: UIViewController {

    // MARK: - properties
    fileprivate let result_Label: UILabel = {
        let label = UILabel()
        label.text = "Language and Articulation Screening Result"
        label.font = UIFont.systemFont(ofSize: 35, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .left
        label.textColor = UIColor.gray
        return label
    }()
    
    fileprivate let screening_Label: UILabel = {
        let label = UILabel()
        label.text = "Screening Information"
        label.font = UIFont.systemFont(ofSize: 25, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .left
        label.textColor = UIColor.systemBlue.withAlphaComponent(0.8)
        return label
    }()
    
    fileprivate let info_TableView: UITableView = {
       let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .green
        tableView.widthAnchor.constraint(equalToConstant: 700).isActive = true
        tableView.heightAnchor.constraint(equalToConstant: 450).isActive = true
       return tableView
    }()
    
    fileprivate let analysis_Label: UILabel = {
        let label = UILabel()
        label.text = "Analysis"
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    fileprivate let ratingButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Change Rating", for: .normal)
        button.setTitleColor(UIColor.systemBlue, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 150).isActive = true
        button.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return button
    }()
    
    fileprivate let overview_Label: UILabel = {
        let label = UILabel()
        label.text = "Overview"
        label.font = UIFont.systemFont(ofSize: 24, weight: .regular)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = UIColor.systemBlue.withAlphaComponent(0.8)
        label.textAlignment = .left
        return label
    }()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }


    // MARK: - Setup UI's
    
    fileprivate func setupUI() {
        
        view.addSubview(result_Label)
        view.addSubview(screening_Label)
        view.addSubview(info_TableView)
        view.addSubview(analysis_Label)
        view.addSubview(ratingButton)
        view.addSubview(overview_Label)
        
        NSLayoutConstraint.activate([
            result_Label.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            result_Label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            result_Label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            screening_Label.topAnchor.constraint(equalTo: result_Label.bottomAnchor, constant: 25),
            screening_Label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            info_TableView.topAnchor.constraint(equalTo: screening_Label.bottomAnchor, constant: 12),
            info_TableView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            analysis_Label.topAnchor.constraint(equalTo: info_TableView.bottomAnchor, constant: 8),
            analysis_Label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            analysis_Label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            ratingButton.topAnchor.constraint(equalTo: analysis_Label.bottomAnchor, constant: 8),
            ratingButton.centerXAnchor.constraint(equalTo: analysis_Label.centerXAnchor),
            overview_Label.topAnchor.constraint(equalTo: ratingButton.bottomAnchor, constant: 8),
            overview_Label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            overview_Label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
        
    }

}
