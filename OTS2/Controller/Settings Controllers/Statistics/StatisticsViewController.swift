//
//  StatisticsViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import SwiftUI

class StatisticsViewController: UIViewController {
    
    // MARK: - Properties
    var full_name_Dic = Dictionary<String, (firstname: String, lastname: String)>()
    let data = ScreeningDataManager.instance.getData()
    
    let statisticsContentViewInHC = UIHostingController(rootView: StatisticsContentView())
    
    //MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationItem.title = "Statistics Report Generator"
        setupHC()

    }
    
    // MARK: - Setup SwiftUI ContentView
    fileprivate func setupHC() {
        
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
   
    @IBAction func generate_ButtonTapped(_ sender: Any) {
        print("generate")
        
    }
    // MARK: - Status bar hidden
    override var prefersStatusBarHidden: Bool {
        true
    }
}
