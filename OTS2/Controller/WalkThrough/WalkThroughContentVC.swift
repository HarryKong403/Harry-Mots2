//
//  WalkThroughContentVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/29/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class WalkThroughContentVC: UIPageViewController {

    // MARK: - Outlets
    @IBOutlet weak var tutorial_ImageView: UIImageView!
    
    @IBOutlet weak var title_LB: UILabel! {
        didSet {
            title_LB.font = UIFont.systemFont(ofSize: 24, weight: .medium)
        }
    }
    @IBOutlet weak var description_LB: UILabel! {
        didSet {
            description_LB.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        }
    }
    
    @IBOutlet weak var page_Control: UIPageControl!
    
    @IBOutlet weak var skip_BT: UIButton!
    
    // MARK: - properties
    var image_TutorialName = ""
    var title_Label = ""
    var desc_Label = ""
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        tutorial_ImageView.image = UIImage(named: image_TutorialName)
        title_LB.text = title_Label
        description_LB.text = desc_Label
    }
    
    // MARK: - Actions
    @IBAction func pageControll_Swipe(_ sender: Any) {
    }
    
  
    @IBAction func skipBT_Pressed(_ sender: Any) {
    }
}
