//
//  InstructionViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/1/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class InstructionVC: UIViewController {
    
    // MARK: - Outlets
    var category_label: UILabel = {
        let label = UILabel()
        label.text = "Category label"
        label.font = UIFont(name: "PingFang HK", size: 17)
        return label
    }()
    var instruction_label: UILabel = {
        let label = UILabel()
        label.text = "Instruction label"
        label.font = UIFont(name: "PingFang HK", size: 14)
        return label
    }()
    
    var question_label: UILabel = {
        let label = UILabel()
        label.text = "Question label"
        label.font = UIFont(name: "PingFang HK", size: 25)
        return label
    }()
    
    var refresh_Button: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(#imageLiteral(resourceName: "repeatNotPressed").withRenderingMode(.alwaysOriginal), for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    var nowRecording: UIImageView = {
        let imageView = UIImageView()
        imageView.image = #imageLiteral(resourceName: "gray")
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    let verticalStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 15
        return stackView
    }()
    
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

        setupViews()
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
            speakWithTSId()
        }
    }
    
    fileprivate func setupViews() {
        
        view.addSubview(verticalStackView)
        verticalStackView.addArrangedSubviews([
            category_label,
            instruction_label,
            question_label
        ])
        verticalStackView.topAnchor.constraint(equalTo: view.topAnchor, constant: 30).isActive = true
        verticalStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        verticalStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true
        verticalStackView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: 0).isActive = true
    
        let spacing: CGFloat = 8
        let topSpacing: CGFloat = 4
        view.addSubview(refresh_Button)
        refresh_Button.widthAnchor.constraint(equalToConstant: 80).isActive = true
        refresh_Button.heightAnchor.constraint(equalToConstant: 80).isActive = true
        refresh_Button.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: topSpacing).isActive = true
        refresh_Button.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -spacing).isActive = true
        
        view.addSubview(nowRecording)
        nowRecording.widthAnchor.constraint(equalToConstant: 80).isActive = true
        nowRecording.heightAnchor.constraint(equalToConstant: 80).isActive = true
        nowRecording.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: topSpacing).isActive = true
        nowRecording.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: spacing).isActive = true
        
        // Do any additional setup after loading the view.
        category_label.adjustsFontSizeToFitWidth = true
        category_label.numberOfLines = 1
        
        instruction_label.adjustsFontSizeToFitWidth = true
        instruction_label.numberOfLines = 1
        
        question_label.adjustsFontSizeToFitWidth = true
        question_label.numberOfLines = 0
    }
    
    override func didMove(toParent parent: UIViewController?) {
        if let parent = parent as? QuestionBaseVC {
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
    
    func speakWithTSId() {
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
