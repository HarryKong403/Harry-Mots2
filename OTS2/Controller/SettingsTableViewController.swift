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

        // Uncomment the following line to preserve selection between presentations
        // self.clearsSelectionOnViewWillAppear = false

        // Uncomment the following line to display an Edit button in the navigation bar for this view controller.
        // self.navigationItem.rightBarButtonItem = self.editButtonItem
    }

    // MARK: - Table view data source

  

    @IBAction func exitButton(sender: UIBarButtonItem) {
        dismiss(animated: true, completion: nil)
    }

}
