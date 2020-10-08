//
//  ButtonsVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/3/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class ButtonsVC: UIViewController {
    
    // MARK: - Properties
    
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
    var nowRecording = false
    var nowPlaying = false
    

   // MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        preparePlayButton()
        preparePlusOneButton()
        prepareZeroButton()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        player.audioPlayer?.stop()
        player.audioRecorder?.stop()
    }
    
    fileprivate func preparePlayButton() {
        
        if AudioRecordingValue().value == true && question.auto_recording == "no" {
            let player = VoiceRecorder()
            player.question_id = question_id
            
            if player.audioFileAvailable() == true {
                play_Button.isHidden = false
            } else {
                play_Button.isHidden = true
            }
        } else {
            record_Button.isHidden = true
            play_Button.isHidden = true
        }
        
        
    }
    
    fileprivate func preparePlusOneButton() {
        
        guard let currentInfo = ScreeningDataManager.instance.currentInfo() else { return }
        if let answer = currentInfo.find_answer_by_question_id(id: question_id) {
            if answer.result == "Passed" {
                setPlusOnePushed()
            }
        }
    }
    
    fileprivate func prepareZeroButton() {
        
        guard let currentInfo = ScreeningDataManager.instance.currentInfo() else { return }
        if let answer = currentInfo.find_answer_by_question_id(id: question_id) {
            if answer.result == "Failed" {
                setZeroPushed()
            }
        }
    }
    
    fileprivate func setupUI() {
        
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
        guard let currentInfo = ScreeningDataManager.instance.currentInfo() else { return }
        currentInfo.setAnswered(id: question_id, judge: "Failed")
        if let category_accuracy = currentInfo.accuracy(categoryID: question.category_id) {
            currentInfo.accuracy_for_category[question_id] = category_accuracy
        }
        ScreeningDataManager.instance.save()
        prepareZeroButton()
        setSwipeGesture(value: true)
        nextPage()
    }
    
    @objc func handlePlayPressed(button: UIButton) {
        if nowRecording == false {
            player.question_id = question_id
            player.question_category = question.category_name
            player.setupAudioRecorder()
            player.audioRecorder?.record()
            play_Button.isHidden = true
        } else {
            player.stopRecording()
            record_Button.setImage(UIImage(named: "SLPS_StartRecord"), for: .normal)
            nowRecording = false
            play_Button.isHidden = true
        }
    }
    
    @objc func handleRecordPressed(button: UIButton) {
        if nowRecording == false {
            player.question_id = question_id
            player.question_category = question.category_name
            player.setupAudioRecorder()
            player.audioRecorder?.record()
            
            play_Button.isHidden = true
            
            record_Button.setImage(UIImage(named: "stop.circle.fill"), for: .normal)
            
            nowRecording = true
        } else {
            player.stopRecording()
            
            record_Button.setImage(#imageLiteral(resourceName: "SLPS_StartRecord").withRenderingMode(.alwaysOriginal), for: .normal)
            nowRecording = false
         
            play_Button.isHidden = false
        }
    }
    
    @objc func handlePromptPressed(button: UIButton) {
        if promptIsShown == false {
            promptPopup = SwiftPopTipView(message: promptString)
            promptPopup?.delegate = self
            promptPopup?.preferredPointDirection = .down
            promptPopup?.presentPointingAtView(prompt_Button, containerView: view, animated: true)
            
            if let info = ScreeningDataManager.instance.currentInfo() {
                if info.num_of_prompt_shown[question_id] == nil {
                    info.num_of_prompt_shown[question_id] = 0
                }
                info.num_of_prompt_shown[question_id]! += 1
            }
            
            promptIsShown = true
        } else {
            promptPopup?.dismissAnimated(true)
            promptIsShown = false
        }
    }
    
    @objc func handleNotePressed(button: UIButton) {
        
        let storyboard = UIStoryboard(name: "PageView", bundle: nil)
        let noteVC = storyboard.instantiateViewController(withIdentifier: "NoteVC") as! NoteVC
        noteVC.modalPresentationStyle = .popover
        
        let size = CGSize(width: 512, height: 150)
        
        noteVC.preferredContentSize = size
        
        if let presentationController = noteVC.popoverPresentationController {
            presentationController.permittedArrowDirections = .down
            presentationController.sourceView = button
            presentationController.sourceRect = button.bounds
        }
        
        noteVC.id = question_id
        
        present(noteVC, animated: true, completion: nil)
    }
    
    @objc func handlePlusPressed(button: UIButton) {
        
        guard let info = ScreeningDataManager.instance.currentInfo() else { return }
        info.setAnswered(id: question_id, judge: "Passed")
        
        //  ; Calculate correct answer rate by category
        if let category_accuracy = info.accuracy(categoryID: question.category_id) {
            info.accuracy_for_category[question.category_id] = category_accuracy
        }
        
        ScreeningDataManager.instance.save()
        setPlusOnePushed()
        setSwipeGesture(value: true)
        nextPage()
    }
    
    @objc func nextPage() {
        if let parentViewController = self.parent {
            if let pageViewController = parentViewController.parent {
                if let screening = pageViewController.parent {
                    if screening is ScreeningPageVC {
                        let vc = screening as! ScreeningPageVC
                        vc.nextPage()
                    }
                }
            }
        }
        
        // stopwatch
        // Calculate total time since timer started in seconds
        time = Date().timeIntervalSinceReferenceDate - Double(startTime)
        
        // Calculate minutes
        minutes = Int(time / 60.0)
        time -= (TimeInterval(minutes) * 60)
            
        // Calculate seconds
        seconds = time
        time -= TimeInterval(seconds)
        
        print("Seconds: ",seconds)
        
        secondsArray.append(seconds)
        print("Seconds Array: ", secondsArray)
        
        populateDiffSecsArray()
        print("Diff Seconds Array: ", diffSecondsArray)

    }

    func populateDiffSecsArray() {
        // populate diffSecondsArray
        for i in 1 ..< secondsArray.count {
            diffSecondsArray.append(secondsArray[i] - secondsArray[i - 1])
        }
    }
    
    func setSwipeGesture(value: Bool) {
        
        for view in (self.parent?.view.subviews)! {
            if view is UIScrollView {
                (view as! UIScrollView).isScrollEnabled = value
            }
        }
    }
    
    func setPlusOnePushed() {
          let image = #imageLiteral(resourceName: "+1")
          plus_Button.setImage(image, for: .normal)

          let image2 = #imageLiteral(resourceName: "0_pushed")
          zero_Button.setImage(image2, for: .normal)
          
      }

    func setZeroPushed() {
        let image = #imageLiteral(resourceName: "0_pushed")
        zero_Button.setImage(image, for: .normal)

        let image2 = #imageLiteral(resourceName: "+1")
        plus_Button.setImage(image2, for: .normal)
        
    }
    
 /*   func startAnimation() {
        UIView.animate(withDuration: 1,
                       delay: 0,
                       options: [.repeat, .autoreverse, .curveEaseInOut],
                       animations: {
                        () in
                        self.record_Button.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
                       }, completion: {
                        (Bool) in
                        
                       })
        
      
    }
    
    func stopAnimation() {
        record_Button.layer.removeAllAnimations()
    } */

  
    
}

extension ButtonsVC: SwiftPopTipViewDelegate {
    
    func popTipViewWasDismissedByUser(_ popTipView: SwiftPopTipView) {
        promptIsShown = false
    }
    
    override func didMove(toParent parent: UIViewController?) {
        if let parent = parent as? QuestionBaseVC {
            parent.prepareButtonView(view: self)
        }
    }
    
}
