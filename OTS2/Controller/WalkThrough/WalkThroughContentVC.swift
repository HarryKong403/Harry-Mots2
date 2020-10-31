//
//  WalkThroughContentVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/29/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class WalkThroughContentVC: UIViewController {

    // MARK: - Outlets
    @IBOutlet weak var tutorial_ImageView: UIImageView!
    
    @IBOutlet weak var title_LB: UILabel! {
        didSet {
            title_LB.font = UIFont.systemFont(ofSize: 24, weight: .medium)
            title_LB.numberOfLines = 0
        }
    }
    @IBOutlet weak var description_LB: UILabel! {
        didSet {
            description_LB.font = UIFont.systemFont(ofSize: 17, weight: .medium)
            description_LB.numberOfLines = 0
        }
    }
    

    // MARK: - properties
    var image_TutorialName = ""
    var title_Label = ""
    var desc_Label = ""
    var index = 0
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        tutorial_ImageView.image = UIImage(named: image_TutorialName)
        title_LB.text = title_Label
        description_LB.text = desc_Label
    }
    
}


