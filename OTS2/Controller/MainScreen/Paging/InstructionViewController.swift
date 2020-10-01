//
//  InstructionViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/1/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class InstructionViewController: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet var category_label: UILabel!
    @IBOutlet var instruction_label: UILabel!
    @IBOutlet var question_label: UILabel!
    @IBOutlet var nowRecording: UIImageView!
    
    // MARK: - Properties
    var prompt_string = ""
    var speak_automatically = true
    var tts_script1 = ""
    var tts_script2 = ""
    var qid = -1
    var tts_identification = 0

    // MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        category_label.adjustsFontSizeToFitWidth = true
        category_label.numberOfLines = 1
        
        instruction_label.adjustsFontSizeToFitWidth = true
        instruction_label.numberOfLines = 1
        
        question_label.adjustsFontSizeToFitWidth = true
        question_label.numberOfLines = 0
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if MinimumInstructionValue().value == true {
            instruction_label.isHidden = true
        }
    }

}
