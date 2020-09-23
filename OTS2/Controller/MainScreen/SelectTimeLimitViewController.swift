//
//  SelectTimeLimitViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/22/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class SelectTimeLimitViewController: UIViewController {
    
    // MARK: - properties
    @IBOutlet var five_minLabel: UIButton!
    @IBOutlet var ten_minLabel: UIButton!
    @IBOutlet var twenty_minLabel: UIButton!
    @IBOutlet var thirty_minLabel: UIButton!
    @IBOutlet var unlimited_minLabel: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    // MARK: - Action
    @IBAction func button_pressed(sender: UIButton) {
         performSegue(withIdentifier: "ShowScreeningCategories", sender: nil)
        
        switch sender.tag {
        case 0:
            Database.instance.time_limit = 5
        case 1:
            Database.instance.time_limit = 10
        case 2:
            Database.instance.time_limit = 20
        case 3:
            Database.instance.time_limit = 30
        case 4:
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
