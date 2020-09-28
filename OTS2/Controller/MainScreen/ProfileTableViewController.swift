//
//  ProfileTableViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/25/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class ProfileTableViewController: UITableViewController {
    
    // MARK: - IBOutlets
    @IBOutlet var screening_date_InputTextField: UITextField!
    @IBOutlet var child_birthdate_datePicker_textField: UITextField!
    
    // MARK: - Properties
    private var screening_DatePicker: UIDatePicker!

    // MARK: - Lifecycles
    
    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.separatorStyle = .none
        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Back", style: .plain, target: self, action: #selector(handleBackButton))
        setupDatePicker()
        
    }

    // MARK: - Actions
    @objc func handleBackButton() {
        dismiss(animated: true, completion: nil)
    }

    @objc func handleDatePicker(datePicker: UIDatePicker) {

         let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MM dd, yyyy"
        screening_date_InputTextField.textColor = UIColor.systemBlue
        screening_date_InputTextField.text = dateFormatter.string(from: datePicker.date)
        child_birthdate_datePicker_textField.text = dateFormatter.string(from: datePicker.date)
        view.endEditing(true)
    }
   
    @objc func handleTapGesture(gesture: UITapGestureRecognizer) {
        screening_date_InputTextField.textColor = UIColor.systemGray
        view.endEditing(true)
    }
    
  
    // MARK: - Setup UI
    fileprivate func setupDatePicker() {
        // Initialized
    
        screening_DatePicker = UIDatePicker()
        screening_DatePicker.datePickerMode = .date
        screening_date_InputTextField.inputView = screening_DatePicker
        child_birthdate_datePicker_textField.inputView = screening_DatePicker
        
        screening_DatePicker.addTarget(self, action: #selector(ProfileTableViewController.handleDatePicker(datePicker:)), for: .valueChanged)
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(ProfileTableViewController.handleTapGesture(gesture:)))
        view.addGestureRecognizer(tapGesture)
    }
    
}
