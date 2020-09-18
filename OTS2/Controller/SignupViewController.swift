//
//  SignupViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/17/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import Eureka
import Firebase
import FirebaseAuth

class SignupViewController: FormViewController {

    var parent_: SettingsViewController? = nil

    override func viewDidLoad() {
        super.viewDidLoad()
        
//        FirebaseApp.configure()

        // Do any additional setup after loading the view.
        form.removeAll()
        
        self.form +++ Section()
            <<< EmailRow("Email") {
                $0.placeholder = "Enter your email"
                $0.title = $0.tag
            }
            <<< PasswordRow("Password") {
                $0.placeholder = "Enter your password"
                $0.title = $0.tag
        }

            <<< ButtonRow("Sign Up") {
                $0.title = $0.tag
                $0.onCellSelection { cell, row in

                    let emailRow: RowOf<String>! = self.form.rowBy(tag: "Email")
                    let passwordRow: RowOf<String>! = self.form.rowBy(tag: "Password")

                    let validate = Validate()
                    let isValidEmailAddress = validate.email(text: emailRow.value ?? "", with: [.notEmpty,.validEmail]) ?? "Passed"

                    switch isValidEmailAddress {
                    case "Must not be empty":
                        Auxiliary.showMessage(title: "Error", body: "Email textfield must not be empty", theme: .error)
                        return
                    case "Must have valid email":
                        Auxiliary.showMessage(title: "Invalid", body: "Please use a different email address", theme: .error)
                        return
                    default:
                        break
                    }
                    
                    if let email = emailRow.value, let password = passwordRow.value {
                        self.signUp(email: email, password: password)
                    } else {
                        Auxiliary.showMessage(title: "Error", body: "Please specify a password", theme: .error)
                    }


                    }.cellSetup({ (cell, row) in
                        cell.backgroundColor = UIColor(red: 114.0/255, green: 3.0/255, blue: 194.0/255, alpha: 1.0)
                        cell.tintColor = UIColor.white
                    })
        }
    }


    private func signUp(email: String, password: String) {
        
        Auth.auth().createUser(withEmail: email, password: password) { (user, error) in
            if let error = error {
                Auxiliary.showMessage(title: "", body: "\(error.localizedDescription)", theme: .error)
                return
            } else {
                Auxiliary.showMessage(title: "", body: "Successfully created user account with uid: \(email).")
                AdminsEmail().value = email
                _ = self.navigationController?.popViewController(animated: true)
            }
        }
    }
    
    // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }
    
}

