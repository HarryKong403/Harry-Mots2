//
//  ChangeEmailController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import Firebase
import Eureka

class ChangeEmailController: FormViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.form +++ Section()
            <<< EmailRow("New Email") {
                $0.placeholder = "Enter your new email"
                $0.title = $0.tag
            }
            <<< PasswordRow("Password") {
                $0.placeholder = "Enter your password"
                $0.title = $0.tag
            }
            <<< ButtonRow("Forgot password?") {
                $0.title = $0.tag
                $0.onCellSelection { (cell, row) in
                    Auth.auth().sendPasswordReset(withEmail: AdminsEmail().value) { (error: Error?) in
                        if let error = error {
                            Auxiliary.showMessage(title: "", body: "\(error.localizedDescription)", theme: .error)
                        } else {
                            Auxiliary.showMessage(title: "", body: "password email sent", theme: .success)
                        }
                    }
                }
            }
            <<< ButtonRow("Change Email") {
                $0.title = $0.tag
                $0.onCellSelection { (cell, row) in
                    let emailRow: RowOf<String>? = self.form.rowBy(tag: "New Email")
                    let passwordRow: RowOf<String>? = self.form.rowBy(tag: "Password")
                    if let email = emailRow?.value, let password = passwordRow?.value {
                        self.changeEmail(email: email, with: password)
                    } else {
                        Auxiliary.showMessage(title: "Email or Password field is empty", body: "Please specify both email and password.")
                    }
                }
            }
    }
    
    private func changeEmail(email: String,with password: String) {
        
        Auth.auth().signIn(withEmail: AdminsEmail().value, password: password) { (user, error) in
            if error != nil {
                Auxiliary.showMessage(title: "", body: "\(error!.localizedDescription)", theme: .error)
                return
            }
            
            // success
            Auxiliary.showMessage(title: "Chenged email", body: "Your email has been changed.", theme: .success)
            AdminsEmail().value = email
            _ = self.navigationController?.popViewController(animated: true)
        }
    }
    
    // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }
}
