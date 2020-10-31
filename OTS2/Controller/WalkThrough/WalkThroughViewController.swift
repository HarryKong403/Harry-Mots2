//
//  MasterViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/29/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class WalkThroughViewController: UIViewController {
    
    @IBOutlet weak var next_BT: UIButton! {
        didSet {
            next_BT.layer.cornerRadius = 25.0
            next_BT.clipsToBounds = true
        }
    }
    
    @IBOutlet weak var skip_BT: UIButton! {
        didSet {
            skip_BT.layer.cornerRadius = 25.0
            skip_BT.clipsToBounds = true
        }
    }
    
    @IBOutlet weak var page_ControlWlak: UIPageControl!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    


}
