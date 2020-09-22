//
//  ChangePasswordViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import Eureka
import Firebase



class ChangePasswordViewController: FormViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.form +++ Section()
            <<< PasswordRow("Current password") {
                $0.placeholder = "Enter your password"
                $0.title = $0.tag
            }
            <<< PasswordRow("New password") {
                $0.placeholder = "Enter your new password"
                $0.title = $0.tag
            }
            <<< PasswordRow("Confirm new password") {
                $0.placeholder = "Confirme your password"
                $0.title = $0.tag
            }
            <<< ButtonRow("Forgot password?") {
                $0.title = $0.tag
                $0.onCellSelection { (cell, row) in
                    let passwordRow: RowOf<String>? = self.form.rowBy(tag: "Current password")
                    let newPassword1: RowOf<String>? = self.form.rowBy(tag: "New password")
                    let newPassword2: RowOf<String>? = self.form.rowBy(tag: "Confirm new password")
                    if let pass1 = newPassword1?.value, let pass2 = newPassword2?.value {
                        if pass1 == pass2 {
                            // only when they match
                            if let password = passwordRow?.value {
                                self.changePassword(password: password, newPassword: pass1)
                            }
                        } else {
                            Auxiliary.showMessage(title: "Email or password field is empty", body: "Please specify both email and password.")
                        }
                    } else {
                        // if does not match
                        Auxiliary.showMessage(title: "Password does not match the confirm password.", body: "When you select a password, you must always type the password twice to confirm it. You did this, and the two passwords you typed do not match.", theme: .error)
                    }
                }.cellSetup { (cell, row) in
                    cell.backgroundColor = UIColor(red: 114.0/255, green: 3.0/255, blue: 194.0/255, alpha: 1.0)
                    cell.tintColor = UIColor.white
                }
            }
    }
    
    private func changePassword(password: String, newPassword: String) {
        Auth.auth().signIn(withEmail: AdminsEmail().value, password: password) { (user, error) in
            if error != nil {
                Auxiliary.showMessage(title: "", body: "\(error!.localizedDescription)", theme: .error)
                return
            }
            
            if let user = Auth.auth().currentUser {
                user.updatePassword(to: newPassword) { (error) in
                    if error != nil {
                        Auxiliary.showMessage(title: "", body: "\(error!.localizedDescription)", theme: .error)
                        return
                    }
                    
                    // Success
                    Auxiliary.showMessage(title: "Changed password", body: "Your password has been changed.", theme: .success)
                    _ = self.navigationController?.popViewController(animated: true)
                }
            }
        }
    }
    
    // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }

}
