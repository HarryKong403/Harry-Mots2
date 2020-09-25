//
//  AgeRangeViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/22/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class AgeRangeViewController: UIViewController {
    
    // MARK: - Properties
    @IBOutlet var two_three_age_label: UIButton!
    @IBOutlet var four_five_age_label: UIButton!
    @IBOutlet var seven_eight_age_label: UIButton!
    @IBOutlet var nine_age_label: UIButton!
    @IBOutlet var ten_age_label: UIButton!

    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    // MARK: - Actions
    @IBAction func button_presses(sender: UIButton) {
        
        performSegue(withIdentifier: "ShowTimeLimit", sender: nil)
        
        switch sender.tag {
        case 0:
            Database.instance.setAge(minAge: 2, maxAge: 3)
        case 1:
            Database.instance.setAge(minAge: 3, maxAge: 5)
        case 2:
            Database.instance.setAge(minAge: 5, maxAge: 7)
        case 3:
            Database.instance.setAge(minAge: 6, maxAge: 9)
        case 4:
            Database.instance.setAge(minAge: 7, maxAge: 10)
        default:
            print("None Selected")
        }
        
    }
    
    
    // MARK: Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }

}
