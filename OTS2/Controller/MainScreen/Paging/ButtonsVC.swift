//
//  ButtonsVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/3/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class ButtonsVC: UIViewController {
    
    var play_Button: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(#imageLiteral(resourceName: "play").withRenderingMode(.alwaysOriginal), for: .normal)
        return button
    }()
    
    var zero_Button: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(#imageLiteral(resourceName: "0_pushed").withRenderingMode(.alwaysOriginal), for: .normal)
        return button
    }()
    
    var record_Button: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(#imageLiteral(resourceName: "SLPS_StartRecord").withRenderingMode(.alwaysOriginal), for: .normal)
        return button
    }()
    
    var note_Button: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(#imageLiteral(resourceName: "noteicon").withRenderingMode(.alwaysOriginal), for: .normal)
        return button
    }()
    
    var prompt_Button: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(#imageLiteral(resourceName: "PromptSuggestion").withRenderingMode(.alwaysOriginal), for: .normal)
        return button
    }()
    
    var plus_Button: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(#imageLiteral(resourceName: "+1").withRenderingMode(.alwaysOriginal), for: .normal)
        return button
    }()
    
    lazy var horizontalStackView: UIStackView = {
       let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.spacing = 15
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    // MARK: - Properties
    let player = VoiceRecorder()
    var promptIsShown = false
    var promptPopup: SwiftPopTipView?
    var promptString = ""
    var question = Question()
    var question_id = 0
    
    var secondsArray = [Double]()
    var diffSecondsArray = [Double]()
    var i: Int = 1
    var minutes: Int = 0
    var seconds: Double = 0

    // timer
    weak var timer: Timer?
    var startTime: Int = 0
    var time: Double = 0
    var elapsed: Double = 0
    var status: Bool = false
    

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        zero_Button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        zero_Button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        
        play_Button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        play_Button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        
        record_Button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        record_Button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        
        prompt_Button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        prompt_Button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        
        note_Button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        note_Button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        
        plus_Button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        plus_Button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        
        view.addSubview(horizontalStackView)
        horizontalStackView.addArrangedSubviews([
            zero_Button,
            record_Button,
            prompt_Button,
            UIView(),
            play_Button,
            note_Button,
            plus_Button
        ])
        
        horizontalStackView.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
        horizontalStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0).isActive = true
        horizontalStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0).isActive = true
        horizontalStackView.bottomAnchor.constraint(equalTo: view.bottomAnchor).isActive = true
        
        zero_Button.addTarget(self, action: #selector(handleZeroPressed(button:)), for: .touchUpInside)
        play_Button.addTarget(self, action: #selector(handlePlayPressed(button:)), for: .touchUpInside)
        prompt_Button.addTarget(self, action: #selector(handlePromptPressed(button:)), for: .touchUpInside)
        record_Button.addTarget(self, action: #selector(handleRecordPressed(button:)), for: .touchUpInside)
        note_Button.addTarget(self, action: #selector(handleNotePressed(button:)), for: .touchUpInside)
        plus_Button.addTarget(self, action: #selector(handlePlusPressed(button:)), for: .touchUpInside)
    }
    
    // MARK: - Actions
    @objc func handleZeroPressed(button: UIButton) {
        print(123)
    }
    
    @objc func handlePlayPressed(button: UIButton) {
        print("Paly here")
    }
    
    @objc func handleRecordPressed(button: UIButton) {
        print("Record here")
    }
    
    @objc func handlePromptPressed(button: UIButton) {
        print("prompt here")
    }
    
    @objc func handleNotePressed(button: UIButton) {
        print("Note here")
    }
    
    @objc func handlePlusPressed(button: UIButton) {
        print("Plus here")
    }
    
}
