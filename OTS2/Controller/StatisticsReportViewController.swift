//
//  StatisticsReportViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/17/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class StatisticsReportViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Mail", style: .plain, target: self, action: #selector(handleMailButton))
    }
    

    // MARK: - Actions
    @objc func handleMailButton() {
        print("Handle sending mail.")
    }
    // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }
}
