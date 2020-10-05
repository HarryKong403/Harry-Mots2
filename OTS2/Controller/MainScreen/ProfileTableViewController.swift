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
    @IBOutlet var nativeLanguage_button: UIButton!
    
    // MARK: - Properties
    private var screening_DatePicker: UIDatePicker!
    private var agePickerView: UIPickerView!
    var pickOptions = [[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18], [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]]
    
    var selectedYears: Int {
         agePickerView.selectedRow(inComponent: 0)
    }

    var selectedMonths: Int {
        agePickerView.selectedRow(inComponent: 2)
    }
    
    // MARK: - Lifecycles
    
    override func viewDidLoad() {
        super.viewDidLoad()

        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Back", style: .plain, target: self, action: #selector(handleBackButton))
        tableView.allowsSelection = true
        tableView.separatorStyle = .none
//        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Back", style: .plain, target: self, action: #selector(handleBackButton))
        
        setupDatePicker()
        
        setupPickerView()
  
        nativeLanguage_button?.addTarget(self, action: #selector(handleNativeButtonPressed), for: .touchUpInside)
//        saveDate()

    }
    
    @objc func handleBackButton() {
        dismiss(animated: true, completion: nil)
    }

    // MARK: - Actions
//    @objc func handleBackButton() {
//        dismiss(animated: true, completion: nil)
//    }
    
    @objc func handleNativeButtonPressed() {
        let vc = NativeLanguageTableViewController()
        navigationController?.pushViewController(vc, animated: true)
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
        screening_date_InputTextField.textColor = UIColor.lightGray
        child_age_textField.textColor = UIColor.lightGray
        view.endEditing(true)
    }
    
  /*  fileprivate func saveDate() {
        if let info = ScreeningDataManager.instance.currentInfo() {
            if info.specialist_name == "" {
                info.specialist_name = DefaultSpecialistNameValue().value
            }
            
//            info.screening_date = 
        }
    } */
  
    // MARK: - Setup UI
    fileprivate func setupDatePicker() {
        // Initialized
    
        screening_DatePicker = UIDatePicker()
        screening_DatePicker.datePickerMode = .date
        screening_DatePicker.preferredDatePickerStyle = .compact
        screening_date_InputTextField?.inputView = screening_DatePicker
        child_birthdate_datePicker_textField?.inputView = screening_DatePicker
        
        screening_DatePicker.addTarget(self, action: #selector(ProfileTableViewController.handleDatePicker(datePicker:)), for: .valueChanged)
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(ProfileTableViewController.handleTapGesture(gesture:)))
        view.addGestureRecognizer(tapGesture)
    }
    
    fileprivate func setupPickerView() {
        
        agePickerView = UIPickerView()
        agePickerView.delegate = self
        agePickerView.dataSource = self
        child_age_textField?.inputView = agePickerView
    }
    

    // MARK: - Navigation
    
}

extension ProfileTableViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 4
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        switch component {
        case 0:
            return pickOptions[0].count
        case 1:
            return 1
        case 2:
            return pickOptions[1].count
        case 3:
            return 1
        default:
            print("error")
        }
        return 0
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
    

    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        agePickerView.reloadComponent(1)
        agePickerView.reloadComponent(3)
//        print(selectedYears)
//        print(selectedMonths)
        child_age_textField.text = "\(selectedYears + 1) years and \(selectedMonths + 1) old month"
        child_age_textField.textColor = UIColor.systemBlue
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
   
        switch component {
        case 0:
            return "\(pickOptions[0][row])"
        case 1:
            return  selectedYears > 8 ? "years" : "year"
        case 2:
            return "\(pickOptions[1][row])"
        case 3:
            return selectedMonths > 8 ? "months" : "month"
        default:
            print("error")
        }
        return ""
    }
    
}



