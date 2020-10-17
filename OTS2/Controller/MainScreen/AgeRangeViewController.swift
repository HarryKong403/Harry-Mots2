//
//  AgeRangeViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/22/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class AgeRangeViewController: UIViewController {
    
 
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        super.prepare(for: segue, sender: sender)
        
        let backItem = UIBarButtonItem()
        backItem.title = navigationItem.title
        navigationItem.backBarButtonItem = backItem
        
        switch segue.identifier {
        case "age_2_3":
            Database.instance.setAge(minAge: 2, maxAge: 3)
        case "age_4_5":
            Database.instance.setAge(minAge: 3, maxAge: 5)
        case "age_6_7":
            Database.instance.setAge(minAge: 5, maxAge: 7)
        case "age_8_9":
            Database.instance.setAge(minAge: 6, maxAge: 9)
        case "age_10":
            Database.instance.setAge(minAge: 7, maxAge: 10)
        default:
            print("None selected")
        }
    }
    
    
    // MARK: Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }

}
