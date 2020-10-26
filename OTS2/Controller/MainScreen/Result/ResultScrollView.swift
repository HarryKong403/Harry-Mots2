//
//  ResultScrollView.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/22/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import Charts

class ResultScrollView: UIScrollView {
    
    // MARK: - properties
     let result_Label: UILabel = {
        let label = UILabel()
        label.text = "Language and Articulation Screening Result"
        label.font = UIFont.systemFont(ofSize: 35, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .left
        label.textColor = UIColor.gray
        return label
    }()
    
     let screening_Label: UILabel = {
        let label = UILabel()
        label.text = "Screening Information"
        label.font = UIFont.systemFont(ofSize: 25, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .left
        label.textColor = UIColor.systemBlue.withAlphaComponent(0.8)
        return label
    }()
    
     var infoTableHeight: CGFloat!
    
     let info_TableView: UITableView = {
       let tableView = UITableView()
        tableView.tag = 1000
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.widthAnchor.constraint(equalToConstant: 700).isActive = true
        tableView.allowsSelection = false
       return tableView
    }()
    
     let analysis_Label: UILabel = {
        let label = UILabel()
        label.text = "Analysis"
        label.numberOfLines = 0
        label.textAlignment = .left
        label.translatesAutoresizingMaskIntoConstraints = false
        label.widthAnchor.constraint(equalToConstant: 700).isActive = true
        label.heightAnchor.constraint(equalToConstant: 150).isActive = true
        return label
    }()
    
     let ratingButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Change Rating", for: .normal)
        button.setTitleColor(UIColor.systemBlue, for: .normal)
        button.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.1)
        button.layer.borderWidth = 0.4
        button.layer.borderColor = UIColor.systemBlue.cgColor
        button.layer.cornerRadius = 12
        button.clipsToBounds = true
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 150).isActive = true
        button.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return button
    }()
    
     let overview_Label: UILabel = {
        let label = UILabel()
        label.text = "Overview"
        label.font = UIFont.systemFont(ofSize: 24, weight: .regular)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = UIColor.systemBlue.withAlphaComponent(0.8)
        label.textAlignment = .left
        return label
    }()
    
     let radarChartView: RadarChartView = {
        let view = RadarChartView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.widthAnchor.constraint(equalToConstant: 700).isActive = true
        view.heightAnchor.constraint(equalToConstant: 700).isActive = true
        return view
    }()
    
     let barChartView: HorizontalBarChartView = {
        let view = HorizontalBarChartView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.widthAnchor.constraint(equalToConstant: 700).isActive = true
        view.heightAnchor.constraint(equalToConstant: 700).isActive = true
        return view
    }()
    
     let summary_Label: UILabel = {
        let label = UILabel()
        label.text = "Summary"
        label.font = UIFont.systemFont(ofSize: 25, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .left
        label.textColor = UIColor.systemBlue.withAlphaComponent(0.8)
        return label
    }()
    
     let summary_TableView: UITableView = {
       let tableView = UITableView()
        tableView.tag = 2000
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.widthAnchor.constraint(equalToConstant: 700).isActive = true
        tableView.allowsSelection = false
       return tableView
    }()
    
    let detail_Label: UILabel = {
        let label = UILabel()
        label.text = "Detail"
        label.font = UIFont.systemFont(ofSize: 25, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .left
        label.textColor = UIColor.systemBlue.withAlphaComponent(0.8)
        return label
    }()
    
     lazy var detail_TableView: UITableView = {
       let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.widthAnchor.constraint(equalToConstant: 700).isActive = true
        tableView.isScrollEnabled = false
        tableView.allowsSelection = false
       return tableView
    }()
    
     let fin_Label: UILabel = {
       let label = UILabel()
        label.text = "The result of this screener does not determine if the studentpatient have any kind of language or articulation related disability. It provides a quick indication that further evaluation could be needed."
        label.textColor = UIColor.gray
        label.translatesAutoresizingMaskIntoConstraints = false
        label.numberOfLines = 0
        label.textAlignment = .left
        label.widthAnchor.constraint(equalToConstant: 700).isActive = true
        label.heightAnchor.constraint(equalToConstant: 100).isActive = true
        return label
    }()
    
     let tableViewDatasource = TableDataSourceOfResult()
     let detailDataSource = TableViewDataSourceOfDetail()
    var detail_TableView_HeightConstraint: NSLayoutConstraint!
    var summary_TableView_HeightConstraint: NSLayoutConstraint!
    var info_TableView_HeightConstraint: NSLayoutConstraint!
    

    init() {
        super.init(frame: .zero)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Setup UI's
     func setupUI() {
    
        self.addSubview(result_Label)
        self.addSubview(screening_Label)
        self.addSubview(info_TableView)
        self.addSubview(analysis_Label)
        self.addSubview(ratingButton)
        self.addSubview(overview_Label)
        self.addSubview(radarChartView)
        self.addSubview(barChartView)
        self.addSubview(summary_Label)
        self.addSubview(summary_TableView)
        self.addSubview(detail_Label)
        self.addSubview(detail_TableView)
        self.addSubview(fin_Label)
        
        NSLayoutConstraint.activate([
            result_Label.topAnchor.constraint(equalTo: self.topAnchor, constant: 12),
            result_Label.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            screening_Label.topAnchor.constraint(equalTo: result_Label.bottomAnchor, constant: 8),
            screening_Label.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            info_TableView.topAnchor.constraint(equalTo: screening_Label.bottomAnchor, constant: 8),
            info_TableView.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            analysis_Label.topAnchor.constraint(equalTo: info_TableView.bottomAnchor, constant: 8),
            analysis_Label.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            analysis_Label.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20),
            ratingButton.topAnchor.constraint(equalTo: analysis_Label.bottomAnchor, constant: 8),
            ratingButton.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            overview_Label.topAnchor.constraint(equalTo: ratingButton.bottomAnchor, constant: 8),
            overview_Label.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            radarChartView.topAnchor.constraint(equalTo: overview_Label.bottomAnchor, constant: 8),
            radarChartView.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            barChartView.topAnchor.constraint(equalTo: radarChartView.bottomAnchor, constant: 8),
            barChartView.centerXAnchor.constraint(equalTo: radarChartView.centerXAnchor),
            summary_Label.topAnchor.constraint(equalTo: barChartView.bottomAnchor, constant: 8),
            summary_Label.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            summary_TableView.topAnchor.constraint(equalTo: summary_Label.bottomAnchor, constant: 8),
            summary_TableView.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            detail_Label.topAnchor.constraint(equalTo: summary_TableView.bottomAnchor, constant: 8),
            detail_Label.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20),
            detail_TableView.topAnchor.constraint(equalTo: detail_Label.bottomAnchor, constant: 8),
            detail_TableView.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            fin_Label.topAnchor.constraint(equalTo: detail_TableView.bottomAnchor, constant: 8),
            fin_Label.centerXAnchor.constraint(equalTo: self.centerXAnchor)
        ])
        
        // Fix the detailTableView Height
        detail_TableView_HeightConstraint = detail_TableView.heightAnchor.constraint(equalToConstant: 500)
        detail_TableView_HeightConstraint.constant = CGFloat(Database.instance.Questions.count * 75)
        detail_TableView_HeightConstraint.isActive = true
        
        // Fix the summaryTableView Height
       summary_TableView_HeightConstraint = summary_TableView.heightAnchor.constraint(equalToConstant: 950)
        summary_TableView_HeightConstraint.isActive = true
        summary_TableView_HeightConstraint.constant = CGFloat(tableViewDatasource.numberOfRowsOfSummaryTable() * 42 + 50)
        
        // Fix the infoTableView Height
       info_TableView_HeightConstraint = info_TableView.heightAnchor.constraint(equalToConstant: 550)
        info_TableView_HeightConstraint.isActive = true
        info_TableView_HeightConstraint.constant = CGFloat(tableViewDatasource.numberOfRowsOfInfomationTable() * 42 + 40)
        
        self.barChartView.delegate = self
        self.radarChartView.delegate = self
        
        
        
    }
    
    // MARK: - TableViews Datasource and Delegate
    
     func setupSummaryAndInfoTableView() {
        
        info_TableView.dataSource = tableViewDatasource
        info_TableView.register(UITableViewCell.self, forCellReuseIdentifier: "infoCell")
        
        summary_TableView.dataSource = tableViewDatasource
        summary_TableView.register(UITableViewCell.self, forCellReuseIdentifier: "summaryCell")
        
        detail_TableView.dataSource = detailDataSource
        detail_TableView.register(DetailTableViewCell.self, forCellReuseIdentifier: "DetailTableViewCell")
        
        
    }
    
}
