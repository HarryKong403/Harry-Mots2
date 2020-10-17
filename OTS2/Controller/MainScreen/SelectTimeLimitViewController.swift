//
//  SelectTimeLimitViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/22/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class SelectTimeLimitViewController: UIViewController {
    

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

   // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        super.prepare(for: segue, sender: sender)
        
        switch segue.identifier {
        case "5min":
            Database.instance.time_limit = 5
        case "10min":
            Database.instance.time_limit = 10
        case "20min":
            Database.instance.time_limit = 20
        case "30min":
            Database.instance.time_limit = 30
        case "unlimited":
            Database.instance.time_limit = 999
        default:
            break
        }
    }

    // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }
}
