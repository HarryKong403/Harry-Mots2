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

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        if speak_automatically == true {
            speackWithTSId()
        }
    }
    
    override func didMove(toParent parent: UIViewController?) {
        if let parent = parent as? BaseQuestionViewController {
            parent.prepareInstructionView(view: self)
        }
    }
    
    func displayNowRecordingIndicator() {
         if let image = UIImage(named: "SLPS_Recording2") {
             nowRecording.image = image
         }
     } 
    
    func stopSpeaking(){
        TextToSpeech.sharedInstance.stopSpeaking()
    }
    
    func speackWithTSId() {
        TextToSpeech.sharedInstance.stopSpeaking()
        
        switch(tts_identification){
        case 2:
            speakShowPicture()
            break
        case 3:
            speakRepeatNumber()
            break
        case 4:
            speakRepeatWord()
            break
        default:
            speakDefault()
        }
    }
    
    func speakDefault() {
        if tts_script2.isEmpty {
            TextToSpeech.sharedInstance.speak(string: tts_script1, delay: 0.0, completion: nil)
            
        } else {
            TextToSpeech.sharedInstance.speak(string: tts_script1, delay: 0.0, completion: { () in
                TextToSpeech.sharedInstance.speak(string: self.tts_script2, delay: 1.0, completion: nil)
            })
        }
    }
    
    
    func speakShowPicture() {
        if tts_script2.isEmpty {
            TextToSpeech.sharedInstance.speak(string: tts_script1, delay: 0.7, completion: nil)
            
        } else {
            TextToSpeech.sharedInstance.speak(string: tts_script1, delay: 0.7, completion: { () in
                TextToSpeech.sharedInstance.speak(string: self.tts_script2, delay: 0.7, completion: nil)
            })
        }
    }
    
    func speakRepeatNumber() {
        if tts_script2.isEmpty {
            TextToSpeech.sharedInstance.speak(string: tts_script1, delay: 0.0, completion: nil)
            
        } else {
            TextToSpeech.sharedInstance.speak(string: tts_script1, delay: 0.0, completion: { () in
                let number = self.tts_script2.components(separatedBy: " - ")
                
                for char in number {
                    TextToSpeech.sharedInstance.speak(string: String(char), delay: 0.5, completion: nil)
                }
            })
        }
    }
    
    func speakRepeatWord() {
        if tts_script2.isEmpty {
            TextToSpeech.sharedInstance.speak(string: tts_script1, delay: 0.0, completion: nil)
            
        } else {
            TextToSpeech.sharedInstance.speak(string: tts_script1, delay: 0.0, completion: { () in
                let words = self.tts_script2.components(separatedBy: ", ")
                
                for word in words {
                    TextToSpeech.sharedInstance.speak(string: word, delay: 0.5, completion: nil)
                }
            })
        }
    }
}
