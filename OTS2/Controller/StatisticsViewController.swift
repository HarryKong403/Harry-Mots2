//
//  StatisticsViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Eureka

class StatisticsViewController: FormViewController {
    
    // MARK: - Properties
    let fullname_Dic = Dictionary<String, (firstname: String, lastname: String)>()
    
    //MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()

        navigationItem.title = "Statistics Report Generator"
        // Do any additional setup after loading the view.
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        Auxiliary.showScrollableNotice(time: 1)
    }

    // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }

}
