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
import Charts

class ResultViewController: UIViewController {
    
    @IBOutlet weak var mailBarButton: UIBarButtonItem!
    
    @IBOutlet weak var gmailBarButton: UIBarButtonItem!
    
    lazy var contentViewSize = CGSize(width: self.view.frame.width, height: self.view.frame.height + 7000) //Step One
    
    lazy var scrollView : UIScrollView = {
        let view = UIScrollView()
        view.contentSize = contentViewSize
        view.backgroundColor = .white
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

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
    
    fileprivate var infoTableHeight: CGFloat!
    
    fileprivate let info_TableView: UITableView = {
       let tableView = UITableView()
        tableView.tag = 1000
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.widthAnchor.constraint(equalToConstant: 700).isActive = true
        tableView.allowsSelection = false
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
    
    fileprivate let overview_Label: UILabel = {
        let label = UILabel()
        label.text = "Overview"
        label.font = UIFont.systemFont(ofSize: 24, weight: .regular)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = UIColor.systemBlue.withAlphaComponent(0.8)
        label.textAlignment = .left
        return label
    }()
    
    fileprivate let radarChartView: RadarChartView = {
        let view = RadarChartView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .systemRed
        view.widthAnchor.constraint(equalToConstant: 700).isActive = true
        view.heightAnchor.constraint(equalToConstant: 700).isActive = true
        return view
    }()
    
    fileprivate let barChartView: BarChartView = {
        let view = BarChartView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .systemBlue
        view.widthAnchor.constraint(equalToConstant: 700).isActive = true
        view.heightAnchor.constraint(equalToConstant: 700).isActive = true
        return view
    }()
    
    fileprivate let summary_Label: UILabel = {
        let label = UILabel()
        label.text = "Summary"
        label.font = UIFont.systemFont(ofSize: 25, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .left
        label.textColor = UIColor.systemBlue.withAlphaComponent(0.8)
        return label
    }()
    
    fileprivate let summary_TableView: UITableView = {
       let tableView = UITableView()
        tableView.tag = 2000
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.widthAnchor.constraint(equalToConstant: 700).isActive = true
        tableView.allowsSelection = false
       return tableView
    }()
    
     fileprivate let detail_Label: UILabel = {
        let label = UILabel()
        label.text = "Detail"
        label.font = UIFont.systemFont(ofSize: 25, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .left
        label.textColor = UIColor.systemBlue.withAlphaComponent(0.8)
        return label
    }()
    
    fileprivate lazy var detail_TableView: UITableView = {
       let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.widthAnchor.constraint(equalToConstant: 700).isActive = true
        tableView.isScrollEnabled = false
        tableView.allowsSelection = false
       return tableView
    }()
    
    fileprivate let fin_Label: UILabel = {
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
    
    fileprivate let tableViewDatasource = TableDataSourceOfResult()
    fileprivate let detailDataSource = TableViewDataSourceOfDetail()
    var detail_TableView_HeightConstraint: NSLayoutConstraint!
    var summary_TableView_HeightConstraint: NSLayoutConstraint!
    var info_TableView_HeightConstraint: NSLayoutConstraint!
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
     
        setupUI()
        setupSummaryAndInfoTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        info_TableView.reloadData()
        summary_TableView.reloadData()
        self.detail_TableView.reloadData()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
    }
    
    
    // MARK: - Setup UI's
    fileprivate func setupUI() {
        
        self.view.addSubview(scrollView)
        
        // constrain the scroll view to 8-pts on each side
        scrollView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 12.0).isActive = true
        scrollView.topAnchor.constraint(equalTo: view.topAnchor, constant: 12.0).isActive = true
        scrollView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -12.0).isActive = true
        scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -12.0).isActive = true
    
        scrollView.addSubview(result_Label)
        scrollView.addSubview(screening_Label)
        scrollView.addSubview(info_TableView)
        scrollView.addSubview(analysis_Label)
        scrollView.addSubview(ratingButton)
        scrollView.addSubview(overview_Label)
        scrollView.addSubview(radarChartView)
        scrollView.addSubview(barChartView)
        scrollView.addSubview(summary_Label)
        scrollView.addSubview(summary_TableView)
        scrollView.addSubview(detail_Label)
        scrollView.addSubview(detail_TableView)
        scrollView.addSubview(fin_Label)
        
        NSLayoutConstraint.activate([
            result_Label.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 12),
            result_Label.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            screening_Label.topAnchor.constraint(equalTo: result_Label.bottomAnchor, constant: 8),
            screening_Label.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            info_TableView.topAnchor.constraint(equalTo: screening_Label.bottomAnchor, constant: 8),
            info_TableView.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor),
            analysis_Label.topAnchor.constraint(equalTo: info_TableView.bottomAnchor, constant: 8),
            analysis_Label.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            ratingButton.topAnchor.constraint(equalTo: analysis_Label.bottomAnchor, constant: 8),
            ratingButton.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor),
            overview_Label.topAnchor.constraint(equalTo: ratingButton.bottomAnchor, constant: 8),
            overview_Label.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            radarChartView.topAnchor.constraint(equalTo: overview_Label.bottomAnchor, constant: 8),
            radarChartView.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor),
            barChartView.topAnchor.constraint(equalTo: radarChartView.bottomAnchor, constant: 8),
            barChartView.centerXAnchor.constraint(equalTo: radarChartView.centerXAnchor),
            summary_Label.topAnchor.constraint(equalTo: barChartView.bottomAnchor, constant: 8),
            summary_Label.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            summary_TableView.topAnchor.constraint(equalTo: summary_Label.bottomAnchor, constant: 8),
            summary_TableView.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor),
            detail_Label.topAnchor.constraint(equalTo: summary_TableView.bottomAnchor, constant: 8),
            detail_Label.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            detail_TableView.topAnchor.constraint(equalTo: detail_Label.bottomAnchor, constant: 8),
            detail_TableView.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor),
            fin_Label.topAnchor.constraint(equalTo: detail_TableView.bottomAnchor, constant: 8),
            fin_Label.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor)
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
        
        // Add Action to ratingButton
        self.ratingButton.addTarget(self, action: #selector(handleRatingButton), for: .touchUpInside)
    }
    
    // MARK: - Actions
    @IBAction func mailBarButton_Pressed(_ sender: Any) {
        
        print("Mail Button Pressed")
    }
    
    
    @IBAction func gmailBarButton_Pressed(_ sender: Any) {
        
        print("Gmail Button Pressed")
    }
    
    @IBAction func exitButton_Pressed(_ sender: Any) {
        
        dismiss(animated: true, completion: nil)
    }
    
    @objc fileprivate func handleRatingButton() {
        let storyboard = UIStoryboard(name: "Result", bundle: nil)
        let intelligibilityViewController = storyboard.instantiateViewController(withIdentifier: "IntelligibilityVC") as? IntelligibilityVC
        intelligibilityViewController?.modalPresentationStyle = .formSheet
        intelligibilityViewController?.parent_ = self
        present(intelligibilityViewController!, animated: true, completion: nil)
    }
    
    // MARK: - TableViews Datasource and Delegate
    
    fileprivate func setupSummaryAndInfoTableView() {
        
        info_TableView.dataSource = tableViewDatasource
        info_TableView.register(UITableViewCell.self, forCellReuseIdentifier: "infoCell")
        
        summary_TableView.dataSource = tableViewDatasource
        summary_TableView.register(UITableViewCell.self, forCellReuseIdentifier: "summaryCell")
        
        detail_TableView.dataSource = detailDataSource
        detail_TableView.delegate = self
        detail_TableView.register(DetailTableViewCell.self, forCellReuseIdentifier: "DetailTableViewCell")
        
    }
    
}

extension ResultViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 75
    }
   
}



