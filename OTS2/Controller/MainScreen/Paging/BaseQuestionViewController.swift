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

        /// The question of this page
    var question = Question()

        /// page index of this page
    var pageIndex = 0

        /// A balloon some questions use
    var poptipview: SwiftPopTipView?

        /// The text view in the upper part.
    var textview: InstructionViewController?

        /// The button view in the lower part.
    var buttonview: ButtonsViewController?

    var checkMarkFactory_: checkMarkFactoryBase = checkMarkFactory()

    
    override func viewDidLoad() {
        super.viewDidLoad()

    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        updateLastViewedQuestionID()
    }

    private func updateLastViewedQuestionID() {
        ScreeningDataManager.instance.currentInfo()!.last_read_question_id = question.id as NSNumber
        ScreeningDataManager.instance.save()

        showHalfwayAlert()
    }

    private func showHalfwayAlert() {
        if let info = ScreeningDataManager.instance.currentInfo() {
            let questions = Database.instance.getQuestions()
            let halfwayQuestionID = questions[questions.count / 2].id

            if question.id == halfwayQuestionID {

                let screening = self.parent?.parent as! ScreeningPageViewController

                screening.stopStopWatch()
                screening.startStopWatch(question: question)

                let duration = info.getDuration()
                let durationText = Auxiliary.durationAsString(duration: duration)
                let estimatedTime = Auxiliary.durationAsString(duration: duration * 2)
                var text = "It took \(durationText) until now. Estimated time is \(estimatedTime)."

                // 時間制限がある //time limit
                if info.time_limit.intValue < 999 {
                    text += " Target time is \(info.time_limit) minutes."
                }
                Auxiliary.showMessage(title: "Halfway", body: text)
            }
        }
    }


    /**
     Set texts into the instruction view.
     https://developer.apple.com/reference/uikit/uiviewcontroller/1621405-didmovetoparentviewcontroller

     - parameter view: a view didMoveToParentViewController function gives.
     */
    func prepareInstructionView(view: InstructionViewController) {
        view.category_label.text = question.category_name
        view.instruction_label.text = question.instruction
        view.question_label.text = question.question
        view.tts_script1 = question.tts1
        view.tts_script2 = question.tts2
        view.prompt_string = question.prompt
        view.qid = question.id
        
        view.tts_identification = question.tts_id
        
        textview = view
        
        showRecordingIndicatorIfNeeded()
    }


    /**
     Set parameters into the button view.
     https://developer.apple.com/reference/uikit/uiviewcontroller/1621405-didmovetoparentviewcontroller

     - parameter view: a view didMoveToParentViewController function gives.
     */

    func prepareButtonView(view: ButtonsViewController) {
        view.promptString = question.prompt
        view.question_id = question.id
        view.question = question
        buttonview = view

//        showRecordingIndicatorIfNeeded()
    }


    /**
     If the next page records automatically, show recording notice.
     If this page records automatically, show a recording indicator.
     ここ直す
     */
    func showRecordingIndicatorIfNeeded() {
        if AudioRecordingValue().value == true {

            let table = Database.instance.getQuestionTable()

            if let question = table[pageIndex] {
                if question.auto_recording == "yes" {
                    textview?.displayNowRecordingIndicator()
                }
            }
        }

    }

    func setImage_(imageView: UIImageView) {
        if let image = UIImage(named: question.image) {
            imageView.image = image
        } else {
            print("Missing main picture: \(question.image)")
            let image = UIImage(named: "gray")
            imageView.image = image
        }

    }

    var balloonCount = 0

    func showBalloon(targetView: UIView, message: String, delegate: SwiftPopTipViewDelegate) {
        if balloonCount == 0 {
            poptipview = SwiftPopTipView(message: message)
            poptipview?.dismissTapAnywhere = false
            poptipview!.delegate = delegate
            poptipview!.presentPointingAtView(targetView, containerView: self.view, animated: true)
            balloonCount = 1
        }
    }
}




//MARK: - methods for buttons

extension BaseQuestionViewController {

    private func initializeButtons() {
        // initialize buttons
        for i in 1...15 {
            if let button = self.view.viewWithTag(i) as? UIButton {
                button.setTitle("", for: .normal)

                button.isHidden = true

                button.layer.borderColor = UIColor.blue.cgColor
                button.layer.borderWidth = 1
                button.layer.cornerRadius = 5
                button.isEnabled = true
            }
        }
    }

    @objc func loadButtons(num_of_buttons: Int) {
        initializeButtons()

        let buttons = min( num_of_buttons, question.buttons.count )
        if buttons == 0 {
            return
        }

        for i in 1...buttons {
            if let button = self.view.viewWithTag(i) as? UIButton {
                button.isHidden = false
                if let image = UIImage(named: question.buttons[i - 1].picture)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal) {
                    button.setTitle("", for: .normal)
                    button.setImage(image, for: .normal)
                } else {
                    button.setTitle(question.buttons[i - 1].description, for: .normal)
                    button.titleLabel!.lineBreakMode = NSLineBreakMode.byWordWrapping
                    button.titleLabel!.numberOfLines = 3
                }

                button.addTarget(self, action: #selector(BaseQuestionViewController.onButton(sender:)), for: .touchUpInside)

                update()
            }
        }
    }



    @objc func onButton(sender: UIButton) {
        let question_id = question.id
        let max_selection = question.max_selection

        // to do
        // 現在のボタンステータスを得る ; Get the current button status
        if let answer = ScreeningDataManager.instance.currentInfo()?.find_answer_by_question_id(id: question_id) {
            var queue = Queue()
            queue.items = answer.button

            let id = sender.tag
            if let index = queue.items.firstIndex(of: id) {
                queue.items.remove(at: index)
            } else {
                queue.append(item: id)
            }

            while queue.count > max_selection {
                _ = queue.shift()
            }

            // ボタンに入るのはタグ番号 tag numbers（1〜15）
            answer.button = queue.items

            update()
        }
    }


    func update() {

        removeCheckmarks()

        if let answer = ScreeningDataManager.instance.currentInfo()?.find_answer_by_question_id(id: question.id) {
            // add checkmark
            for each in answer.button {
                if let button = self.view.viewWithTag(each) as? UIButton {

                    if let checkmark = checkMarkFactory_.instance(), let index = answer.button.firstIndex(of: each) {
                        checkmark.number = index + 1
                        checkmark.checked = true
                        checkmark.isOpaque = false
                        checkmark.backgroundColor = UIColor(white: 1.0, alpha: 0.0)
                        button.addSubview(checkmark)
                    }
                }
            }
        }
    }


    func removeCheckmarks() {
        // remove all checkmark
        for each in 1...15 {
            if let button = self.view.viewWithTag(each) as? UIButton {
                for view in button.subviews {
                    if view is CheckMark {
                        view.removeFromSuperview()
                    }

                }
            }
        }
    }
}





//MARK: - utility methods.


extension BaseQuestionViewController {
    func setSwipeGesture(value: Bool) {
        for view in (self.parent?.view.subviews)! {
            if view is UIScrollView {
                (view as! UIScrollView).isScrollEnabled = value
            }
        }
    }

    func disableAllScroll(view: UIView) {
        for subview in view.subviews {
            if subview is UIScrollView {
                let theView = subview as! UIScrollView
                theView.isScrollEnabled = false
                theView.bounces = false
            }
        }
    }

}
