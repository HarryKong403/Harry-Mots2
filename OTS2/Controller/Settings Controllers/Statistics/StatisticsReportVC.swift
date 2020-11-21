//
//  StatisticsReportVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/20/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import SwiftUI

class StatisticsReportVC: UIViewController {
    
    // MARK: - Properties
    let statisticsReportCVInHC = UIHostingController(rootView: StatisticsReportContentView())
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupReportHC()
    }
    
    
    // MARK: - Setup SwiftUI ContentView
    fileprivate func setupReportHC() {
        
        addChild(statisticsReportCVInHC)
        view.addSubview(statisticsReportCVInHC.view)
        statisticsReportCVInHC.didMove(toParent: self)
        
        statisticsReportCVInHC.view.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            statisticsReportCVInHC.view.topAnchor.constraint(equalTo: view.topAnchor),
            statisticsReportCVInHC.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            statisticsReportCVInHC.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            statisticsReportCVInHC.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    
    // MARK: - status bar hidden
    override var prefersStatusBarHidden: Bool {
        true
    }
}
