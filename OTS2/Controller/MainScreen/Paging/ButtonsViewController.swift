//
//  ButtonsViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/1/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class ButtonsViewController: UIViewController, SwiftPopTipViewDelegate {
    func popTipViewWasDismissedByUser(_ popTipView: SwiftPopTipView) {
        promptIsShown = false
    }
    
    
    // MARK: - Outlets
    @IBOutlet var play_Button: UIButton!
    @IBOutlet var plusOne_Button: UIButton!
    @IBOutlet var promptSuggestion_Button: UIButton!
    @IBOutlet var record_Button: UIButton!
    @IBOutlet var zero_Button: UIButton!
    
    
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
    var nowPlaying = false
    var nowRecording = false
    
    // MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        preparePlayButton()
        prepareZeroButton()
        preparePlusOneButton()
        
        if MinimumInstructionValue().value == true {
            promptSuggestion_Button.isHidden = true
        }

        if promptString.isEmpty {
            promptSuggestion_Button.isHidden = true
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        player.audioPlayer?.stop()
        player.audioRecorder?.stop()
    }
    
    override func didMove(toParent parent: UIViewController?) {
        
        if let parent = parent as? BaseQuestionViewController {
            parent.prepareButtonView(view: self)
        }
    }
    
    
    func preparePlusOneButton() {
        
        if let answer = ScreeningDataManager.instance.currentInfo()!.find_answer_by_question_id(id: question_id) {
            if answer.result == "Passed" {
                setPlusOnePushed()
            }
        }
    }
    
    func prepareZeroButton() {
        if let answer = ScreeningDataManager.instance.currentInfo()!.find_answer_by_question_id(id: question_id) {
            if answer.result == "Failed" {
                setZeroButtonPushed()
            }
        }
    }
    
    func setSwipeGesture(value: Bool) {
        
        for view in (self.parent?.view.subviews)! {
            if view is UIScrollView {
                (view as! UIScrollView).isScrollEnabled = value
            }
        }
        
    }
    
    func startAnimation() {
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
    }
    
    
    func setZeroButtonPushed() {
        
        let image = UIImage(named: "0_pushed")
        zero_Button.setImage(image, for: .normal)

        let image2 = UIImage(named: "+1")
        plusOne_Button.setImage(image2, for: .normal)
    }
    
    
    func setPlusOnePushed() {
        
        let image = UIImage(named: "+1_pushed")
        plusOne_Button.setImage(image, for: .normal)

        let image2 = UIImage(named: "0")
        zero_Button.setImage(image2, for: .normal)
        
    }
    
    
    func preparePlayButton() {
        if AudioRecordingValue().value == true && question.auto_recording == "no"{
            let player = VoiceRecorder()
            player.question_id = question_id
            
            if player.audioFileAvailable() == true {
                // Read = there is a file; Readable = There is a file
                play_Button.isHidden = false
            } else {
                play_Button.isHidden = true
            }
        } else {
            record_Button.isHidden = true
            play_Button.isHidden = true
        }
    }
    
    // MARK: - Actions
    @IBAction func didDisplayPromptSuggestion(_ sender: UIButton) {
        
        if promptIsShown == false {
            promptPopup = SwiftPopTipView(message: promptString)
            promptPopup?.delegate = self
            promptPopup?.preferredPointDirection = .down
            promptPopup?.presentPointingAtView(promptSuggestion_Button, containerView: view, animated: true)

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
    
    @IBAction func note(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "PageView", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "NoteViewController") as! NoteViewController
        vc.modalPresentationStyle = .popover
        
        let size = CGSize(width: 512, height: 150)
        
        vc.preferredContentSize = size
        
        if let presentationController = vc.popoverPresentationController {
            presentationController.permittedArrowDirections = .down
            presentationController.sourceView = sender
            presentationController.sourceRect = sender.bounds
        }
        
        vc.id = question_id
        
        present(vc, animated: true, completion: nil) 
    }
    
    @IBAction func plusOne_Pressed(_ sender: UIButton) {
        let info = ScreeningDataManager.instance.currentInfo()!
        
        info.setAnswered(id: question_id, judge: "Passed")
        
        // Calculate the correct answer rate by category ; Calculate correct answer rate by category
        if let category_accuracy = info.accuracy(categoryID: question.category_id) {
            info.accuracy_for_category[question.category_id] = category_accuracy
        }
        
        ScreeningDataManager.instance.save()
        
        setPlusOnePushed()
        //        RunLoop.current.run(until: Date(timeIntervalSinceNow: 0.3))
        setSwipeGesture(value: true)
        
        nextPage()
    }
    
    @objc func nextPage() {
        if let parentViewController = self.parent {
            if let pageViewController = parentViewController.parent {
                if let screening = pageViewController.parent {
                    if screening is ScreeningPageViewController {
                        let vc = screening as! ScreeningPageViewController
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
    
    @IBAction func recordButton_Pressed(_ sender: UIButton) {
        
        if nowRecording == false {
            player.question_id = question_id
            player.question_category = question.category_name
            player.setupAudioRecorder()
            player.audioRecorder?.record()
            
            // Turn off the play button ; Erase play button
            play_Button.isHidden = true
            
            record_Button.setImage(UIImage(named: "SLPS_Recording2"), for: .normal)
            
            nowRecording = true
            
        } else {
            
            player.stopRecording()
            
            record_Button.setImage(UIImage(named: "SLPS_StartRecord"), for: .normal)
            nowRecording = false
            
            // Show play button ; Erase play button
            play_Button.isHidden = false
        }
    }
    
  
    
    @IBAction func zero_ButtonPressed(_ sender: UIButton) {
        let info = ScreeningDataManager.instance.currentInfo()!
        info.setAnswered(id: question_id, judge: "Failed")
        
        // Calculate correct answer rate by category
        if let category_accuracy = info.accuracy(categoryID: question.category_id) {
            info.accuracy_for_category[question.category_id] = category_accuracy
        }
        
        ScreeningDataManager.instance.save()
        
        prepareZeroButton()
        setSwipeGesture(value: true)
        
        nextPage()
    }
    
    @IBAction func play_ButtonPressed(_ sender: UIButton) {
        if nowPlaying == false {
            nowPlaying = true
            player.question_id = question_id
            player.question_category = question.category_name
            player.play(completion: {
                self.play_Button.setImage(UIImage(named: "SLPS_Play"), for: .normal)
                self.nowPlaying = false
            })

            play_Button.setImage(UIImage(named: "stop.circle"), for: .normal)
        } else {
            player.stopPlaying()
        }
    }
    
    // stopWatch
    func start() {
        guard timer == nil else { return }
        timer = Timer.scheduledTimer(timeInterval: 60, target: self, selector: #selector(nextPage), userInfo: nil, repeats: false)
    }
    
    func stop() {
        guard timer != nil else { return }
        timer?.invalidate()
        timer = nil
    }

}
