//
//  SettingsTableViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/12/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class SettingsTableViewController: UITableViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.separatorStyle = .none
    }

    // MARK: - Table view data source

    
    @IBAction func exitButton(sender: UIBarButtonItem) {
        dismiss(animated: true, completion: nil)
    }
    
    // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }

}
