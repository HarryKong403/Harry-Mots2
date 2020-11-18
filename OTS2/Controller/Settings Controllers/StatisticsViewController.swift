//
//  StatisticsViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class StatisticsViewController: UIViewController {
    
    // MARK: - Properties
    var full_name_Dic = Dictionary<String, (firstname: String, lastname: String)>()
    let data = ScreeningDataManager.instance.getData()
    
    //MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .green

    }
   
    
}
