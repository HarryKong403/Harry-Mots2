//
//  BaseQuestionViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/1/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

// A base class of a content view controller of UIPageViewController for screening view.
class BaseQuestionViewController: UIViewController {
    
    // The question of this page
    var question = Question()
    
    // page index of this page
    var pageIndex = 0
    
    // A balloon some questions use
    var popTipView: SwiftPopTipView?
    
    // The text view in the upper part.
    var textView: InstructionViewController?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

}
