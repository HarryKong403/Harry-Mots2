//
//  NoteViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/1/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class NoteViewController: UIViewController {
    
    @IBOutlet var noteTextView: UITextView!
    var id = 0
    
    
    // MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        noteTextView.layer.borderColor = UIColor.gray.cgColor
        noteTextView.layer.borderWidth = 1
        noteTextView.layer.cornerRadius = 10

        if let answer = ScreeningDataManager.instance.currentInfo()!.find_answer_by_question_id(id: id) {
            noteTextView.text = answer.memo
        }
    }
    
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        if let answer = ScreeningDataManager.instance.currentInfo()!.find_answer_by_question_id(id: id) {
            answer.memo = noteTextView.text
            ScreeningDataManager.instance.save()
        }
    }

}
