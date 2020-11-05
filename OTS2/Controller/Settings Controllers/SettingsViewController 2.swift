//
//  SettingsViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/17/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import Eureka


class SettingsViewController: FormViewController {
    
    var navigationOptionsBackup: RowNavigationOptions?
    
    
    // MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationOptions = RowNavigationOptions.Enabled.union(.SkipCanNotBecomeFirstResponderRow)
        navigationOptionsBackup = navigationOptions
        
        form.inlineRowHideOptions = InlineRowHideOptions.AnotherInlineRowIsShown.union(.FirstResponderChanges)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        initializeForm()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        Auxiliary.showScrollableNotice(time: 1)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "SignupViewController"
        {
            let next = segue.destination as? SignupViewController
            next!.parent_ = self
        }
    }
    
    // MARK: - Build
    func initializeForm() {
        form.removeAll()
        
        form
            +++ Section("Statistics settings")
            <<< ButtonRow("Open statistics page (for report generation)") {
                $0.title = $0.tag
                $0.presentationMode = .segueName(segueName: "StatisticsSegue", onDismiss: nil)
                }.cellUpdate() {cell, row in
                    if #available(iOS 10.0, *) {
                        cell.textLabel?.textColor = UIColor(displayP3Red: 0.0, green: 122.0/255.0, blue: 1.0, alpha: 1.0)
                    } else {
                        // Fallback on earlier versions
                    }
//                    cell.textLabel?.textColor = UIColor.white
            cell.textLabel?.font = UIFont.boldSystemFont(ofSize: 18.0)
            }
            
            +++ Section("Text-to-speech")
            
            <<< SwitchRow("Text-to-speech enabled") {
                $0.value = TextToSpeechEnabled().value
                $0.title = "Enabled"
                }.onChange({ row in
                    TextToSpeechEnabled().value = row.value!
                })
            
            <<< SliderRow("Speed") {
                $0.title = "Speed"
                $0.value = TextToSpeechSpeedInValue().value
                $0.cell.slider.maximumValue = 0.1
                $0.cell.slider.minimumValue = 80
                }.onChange({ row in
                    TextToSpeechSpeedInValue().value = row.value!
                })
            
            <<< SliderRow("Pitch") {
                $0.title = "Pitch"
                $0.value = TextToSpeechPitchValue().value
                $0.cell.slider.maximumValue = 2.0
                $0.cell.slider.minimumValue = 0.5
                }.onChange({ row in
                    TextToSpeechPitchValue().value = row.value!
                })
            
            <<< SliderRow("Volume") {
                $0.title = "Volume"
                $0.value = TextToSpeechVolumeValue().value
                $0.cell.slider.maximumValue = 1.0
                $0.cell.slider.minimumValue = 0.0
                }.onChange({ row in
                    TextToSpeechVolumeValue().value = row.value!
                })
            
            +++ Section("Audio recording")
            <<< SwitchRow("Audio recording enabled") {
                $0.value = AudioRecordingValue().value
                $0.title = "Audio recording enabled"
                }.onChange({ row in
                    AudioRecordingValue().value = row.value!
                })

            <<< SwitchRow("Enable Continuous Recording Mode") {
                $0.title = $0.tag
                $0.value = EnableContinuousRecordingMode().value
                $0.hidden = .function(["Audio recording enabled"], { form -> Bool in
                    let row: RowOf<Bool>! = form.rowBy(tag: "Audio recording enabled")
                    return row.value! == true ? false : true
                })}.onChange({ row in
                    EnableContinuousRecordingMode().value = row.value!
                })
            
            +++ Section("Minimum Instruction")
            <<< SwitchRow("Minimum instruction enabled") {
                $0.value = MinimumInstructionValue().value
                $0.title = "Minimum instruction enabled"
                }.onChange({ row in
                    MinimumInstructionValue().value = row.value!
                })
            
            
            +++ Section("User")
            <<< TextRow("Default specialist's name") {
                $0.title = "Default clinician's name"
                $0.placeholder = "Enter default clinician's first and last name"
                $0.value = DefaultSpecialistNameValue().value
                }.onChange({ row in
                    if let value = row.value {
                        DefaultSpecialistNameValue().value = value
                    }
                })
            
            <<< EmailRow() {
                $0.title = "Default email"
                $0.value = DefaultMailAddressValue().value
                $0.placeholder = "Enter default clinician's email address"
                }.onChange({ row in
                    if let value = row.value {
                        DefaultMailAddressValue().value = value
                    }
                })
            
            +++ Section(header: "Question Settings", footer: "These options above affect only when you create a new screening data. In other words, questions in existing data will not be changed even if you change question settings.")
            
            <<< SwitchRow("Show articulation questions") {
                $0.value = ShowArticulationQuestions().value
                $0.title = "Show articulation questions"
                }.onChange({ row in
                    ShowArticulationQuestions().value = row.value!
                })
            
            <<< SwitchRow("Only do articulation questions") {
                $0.title = $0.tag
                $0.value = OnlyDoArticulationQuestions().value
                $0.hidden = .function(["Show articulation questions"], { form -> Bool in
                    let row: RowOf<Bool>! = form.rowBy(tag: "Show articulation questions")
                    return row.value! == true ? false : true
                })}.onChange({ row in
                    OnlyDoArticulationQuestions().value = row.value!
                })
            
            <<< SwitchRow("Show grammatical questions") {
                $0.value = ShowGrammaticalQuestions().value
                $0.title = $0.tag
                $0.hidden = .function(["Show articulation questions", "Only do articulation questions"], { form -> Bool in
                    
                    let articulation: RowOf<Bool>! = form.rowBy(tag: "Show articulation questions")
                    let only_articulation: RowOf<Bool>! = form.rowBy(tag: "Only do articulation questions")
                    
                    if articulation.value == false {
                        return false
                    }
                    
                    return only_articulation.value ?? false
                })
                }.onChange({ row in
                    ShowGrammaticalQuestions().value = row.value!
                })
            
            +++ Section("Student")
            <<< MyStepperRow("Pass percentage") {
                $0.title = "Minimum percentage to pass"
                $0.value = Int(PassPercentageValue().value)
                }.onChange({ row in PassPercentageValue().value = Int(row.value!) })
            
            
            +++ Section(header: "Administrator Settings", footer: "This function requires Internet connection.")
        
            <<< ButtonRow("Sign up") {
                $0.title = $0.tag
                $0.presentationMode = .segueName(segueName: "SignupViewController", onDismiss: nil)
                $0.hidden = Condition(booleanLiteral: !AdminsEmail().value.isEmpty)
            }
            
            <<< ButtonRow("Change email") {
                $0.title = $0.tag
                $0.presentationMode = .segueName(segueName: "ChangeEmail", onDismiss: nil)
                $0.hidden = Condition(booleanLiteral: AdminsEmail().value.isEmpty)
            }
            <<< ButtonRow("Change password") {
                $0.title = $0.tag
                $0.presentationMode = .segueName(segueName: "ChangePassword", onDismiss: nil)
                $0.hidden = Condition(booleanLiteral: AdminsEmail().value.isEmpty)
            }
            <<< LabelRow("Admin's email") {
                $0.title = "Admin's email"
                $0.value = AdminsEmail().value
                $0.hidden = Condition(booleanLiteral: AdminsEmail().value.isEmpty)
        }
    }

    // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }
    
    // MARK: - Exit bar button
    @IBAction func exitButton(sender: UIBarButtonItem) {
        dismiss(animated: true, completion: nil)
    }
}
