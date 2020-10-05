//
//  Question5VC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/5/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question5VC: QuestionBaseVC {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        checkMarkFactory_ = CheckMarkNumberFactory()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadButtons(num_of_buttons: 9)
    }
}
