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
    
    lazy var scrollView : ResultScrollView = {
        let view = ResultScrollView()
        view.contentSize = contentViewSize
        view.backgroundColor = .white
        view.bounces = false
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

   
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        scrollView.barChartView.delegate = self
        scrollView.radarChartView.delegate = self
        setupScrollView()
        scrollView.setupUI()
        scrollView.setupSummaryAndInfoTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        scrollView.info_TableView.reloadData()
        scrollView.summary_TableView.reloadData()
        scrollView.detail_TableView.reloadData()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
    }
    
    func setupScrollView() {
        
        self.view.addSubview(scrollView)
        
        // constrain the scroll view to 8-pts on each side
        scrollView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 12.0).isActive = true
        scrollView.topAnchor.constraint(equalTo: view.topAnchor, constant: 12.0).isActive = true
        scrollView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -12.0).isActive = true
        scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -12.0).isActive = true
        
        // Add Action to ratingButton
        scrollView.ratingButton.addTarget(self, action: #selector(handleRatingButton), for: .touchUpInside)
        scrollView.detail_TableView.delegate = self
    }
    
    // MARK: - LayoutSubViews for Charts
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        setupRadarChartView()
        setupBarChartView()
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
    
    // MARK: - Actions
    @objc fileprivate func handleRatingButton() {
        let storyboard = UIStoryboard(name: "Result", bundle: nil)
        let intelligibilityViewController = storyboard.instantiateViewController(withIdentifier: "IntelligibilityVC") as? IntelligibilityVC
        intelligibilityViewController?.modalPresentationStyle = .formSheet
        intelligibilityViewController?.parent_ = self
        present(intelligibilityViewController!, animated: true, completion: nil)
    }
    
}

extension ResultViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 75
    }
   
}



