//
//  StatisticsViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import SwiftUI

class StatisticsViewController: UIViewController {
    
    // MARK: - Properties
    let data = ScreeningDataManager.instance.getData()
    
    
    //MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationItem.title = "Statistics Report Generator"
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Generate", style: .plain, target: self, action: #selector(handleGenerateButton))
        setupHC()

    }
    
    // MARK: - Setup SwiftUI ContentView
    fileprivate func setupHC() {
        
        let statisticsContentViewInHC = UIHostingController(rootView: StatisticsContentView().environmentObject(StatisticsReportViewModel()).environment(\.managedObjectContext, (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext))
        
        addChild(statisticsContentViewInHC)
        view.addSubview(statisticsContentViewInHC.view)
        statisticsContentViewInHC.didMove(toParent: self)
        
        statisticsContentViewInHC.view.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            statisticsContentViewInHC.view.topAnchor.constraint(equalTo: view.topAnchor),
            statisticsContentViewInHC.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            statisticsContentViewInHC.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            statisticsContentViewInHC.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    // MARK: - Generate Button Pressed
   
   
    
    
    @objc fileprivate func handleGenerateButton() {
        if data.isEmpty {
            Auxiliary.showMessage(title: "Error", body: "Recent screening data is needed to generate a report.")
        } else {
            let vc = StatisticsReportVC()
            navigationController?.pushViewController(vc, animated: true)
        }
    }
  
    // MARK: - Status bar hidden
    override var prefersStatusBarHidden: Bool {
        true
    }
}
