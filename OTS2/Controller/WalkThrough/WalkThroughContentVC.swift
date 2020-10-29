//
//  WalkThroughContentVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/29/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class WalkThroughContentVC: UIPageViewController {

    @IBOutlet weak var tutorial_ImageView: UIImageView!
    
    var image_TutorialName = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()

        tutorial_ImageView.image = UIImage(named: image_TutorialName)
    }
    

  
}
