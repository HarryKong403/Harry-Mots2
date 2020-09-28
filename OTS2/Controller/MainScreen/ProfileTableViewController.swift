//
//  ProfileTableViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/25/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import Eureka

class ProfileTableViewController: UITableViewController {
    
    // MARK: - IBOutlets
    @IBOutlet var screening_date_InputTextField: UITextField!
    @IBOutlet var child_birthdate_datePicker_textField: UITextField!
    @IBOutlet var child_age_textField: UITextField!
    
    // MARK: - Properties
    private var screening_DatePicker: UIDatePicker!
    private var pickerView: UIPickerView!
    private var pickerYears = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18]
    private let yearsUnit = ["years", "years"]
    private let pickerMonths = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
    private let monthsUnit = ["months", "month"]
    var selectedRow: Int {
         pickerView.selectedRow(inComponent: 0)
    }

    // MARK: - Lifecycles
    
    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.separatorStyle = .none
        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Back", style: .plain, target: self, action: #selector(handleBackButton))
        
        setupDatePicker()
        
        setupPickerView()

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
        screening_DatePicker.preferredDatePickerStyle = .compact
        screening_date_InputTextField.inputView = screening_DatePicker
        child_birthdate_datePicker_textField.inputView = screening_DatePicker
        
        screening_DatePicker.addTarget(self, action: #selector(ProfileTableViewController.handleDatePicker(datePicker:)), for: .valueChanged)
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(ProfileTableViewController.handleTapGesture(gesture:)))
        view.addGestureRecognizer(tapGesture)
    }
    
    fileprivate func setupPickerView() {
        
        pickerView = UIPickerView()
        pickerView.delegate = self
        pickerView.dataSource = self
        child_age_textField.inputView = pickerView
    }
    
}

extension ProfileTableViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 4
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        switch component {
        case 0:
            return pickerYears.count
        case 1:
            return 1
        case 2:
            return pickerMonths.count
        case 3:
            return 1
        default:
            print("Fatal error due to PickerView")
        }
        return 1
    }
    
    public func pickerView(_ pickerView: UIPickerView, widthForComponent component: Int) -> CGFloat {
        switch(component) {
        case 0:
            return 40
        case 1:
            return 100
        case 2:
            return 40
        case 3:
            return 100
        default:
            return 0
        }
    }
    
 /*   func pickerView(_ pickerView: UIPickerView, attributedTitleForRow row: Int, forComponent component: Int) -> NSAttributedString? {
        var color = UIColor.gray

            if row == selectedRow {
                color = UIColor.blue
            } else if selectedRow == row - 1 || selectedRow == row + 1 {
                color = UIColor.black
            }

            return NSAttributedString(string: "\(pickerYears[row])", attributes: [NSAttributedString.Key.foregroundColor: color])
    } */
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        switch component {
        case 0:
            return "\(pickerYears[row])"
        case 1:
            if row == selectedRow {
                if row >= 10 {
                    return "years"
                } else {
                    return "year"
                }
            }
        case 2:
            return "\(pickerMonths[row])"
        case 3:
            return selectedRow >= 10 ? "months" : "month"
        default:
            print("Fatal Error due to PickeView")
        }
        return "default"
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        pickerView.reloadComponent(component)
    }
    
   
    
}



