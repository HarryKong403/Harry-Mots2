//
//  Question1VC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/5/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question1VC: QuestionBaseVC {
    
    @IBOutlet weak var imageView1: UIImageView!
   
    @IBOutlet weak var button9: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if question.max_selection != 1 {
            checkMarkFactory_ = CheckMarkNumberFactory()
        }
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setImage_(imageView: imageView1)
        loadButtons(num_of_buttons: 9)
    }
}
