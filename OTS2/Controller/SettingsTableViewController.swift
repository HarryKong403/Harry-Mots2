//
//  SettingsTableViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/12/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class SettingsTableViewController: UITableViewController, UITextViewDelegate {

    @IBOutlet var textToSpeech_Enabled: UISwitch!
    @IBOutlet var textToSpeech_Speed: UISlider!
    @IBOutlet var textToSpeech_SpeedLable: UILabel!
    @IBOutlet var textToSpeech_Volume: UISlider!
    @IBOutlet var textToSpeech_VolumeLabel: UILabel!
    @IBOutlet var textToSpeech_Pitch: UISlider!
    @IBOutlet var textToSpeech_PitchLabel: UILabel!
    @IBOutlet var user_ClinicianNameLabel: UILabel!
    @IBOutlet var user_ClinicianTextView: UITextView!
    @IBOutlet var user_emailLable: UILabel!
    @IBOutlet var user_emailTextView: UITextView!
    @IBOutlet var student_stepper: UIStepper!
    @IBOutlet var student_stepper_label: UILabel!
    
    // MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.separatorStyle = .none
        user_emailTextView.delegate = self
        user_ClinicianTextView.delegate = self
    }

    // MARK: - Table view data source

    // MARK: - TableView Delegate
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    // MARK: - Actions
    @IBAction func exitButton(sender: UIBarButtonItem) {
        dismiss(animated: true, completion: nil)
    }
    
    @IBAction func speedSlider(sender: UISlider) {
        let currentValue = Float(sender.value)
        switch sender.tag {
        case 0:
            textToSpeech_SpeedLable.text = String(format: "%.2f", currentValue)
        case 1:
            textToSpeech_PitchLabel.text = String(format: "%.2f", currentValue)
        case 2:
            textToSpeech_VolumeLabel.text = String(format: "%.2f", currentValue)
        default:
            break
        }
        
    }
    
    @IBAction func student_stepper(sender: UIStepper) {
        student_stepper_label.text = "\(sender.value)"
    }
    
  // MARK: - TextView Delegate
    func textViewDidBeginEditing(_ textView: UITextView) {

        switch textView.tag {
        case 0:
            user_ClinicianNameLabel.textColor = UIColor.systemBlue
        case 1:
            user_emailLable.textColor = UIColor.systemBlue
        default:
            break
        }
    }
    
    // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }

}
