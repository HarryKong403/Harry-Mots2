//
//  AutoRecorderNoticeController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/2/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class AutoRecordedNoticeVC: QuestionBaseVC, UIGestureRecognizerDelegate {

    @IBOutlet var category_nameLabel: UILabel!
    @IBOutlet var upcomingLabel: UILabel!
    @IBOutlet var categoryLabel: UILabel!
    @IBOutlet var cautionLabel: UILabel!


    override func viewDidLoad() {
        super.viewDidLoad()

        let tapGesture: UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(AutoRecordedNoticeVC.tapped))
        tapGesture.delegate = self
        self.view.addGestureRecognizer(tapGesture)
        cautionLabel.text = warns_that_the_capacity_will_be_used_up_when_recording_is_ON()
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        category_nameLabel.text = question.category_name
    }


    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        TextToSpeech.sharedInstance.stopSpeaking()

    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)

    }

    @objc func tapped(sender: UITapGestureRecognizer) {
        
        if let parentViewController = self.parent {
            
            if let pageViewController = parentViewController.parent {

                (pageViewController as? ScreeningPageVC)?.nextPage()
            }
        }
    }

    func warns_that_the_capacity_will_be_used_up_when_recording_is_ON() -> String {
//        var message = ""


        if AudioRecordingValue().value != true {
            return ""
        }

        return "Please do not leave the app recording for an extended period of time, as there is a risk of running out of iPad storage."

    }

}
