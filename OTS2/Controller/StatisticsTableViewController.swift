//
//  StatisticsTableViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/13/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class StatisticsTableViewController: UITableViewController {

    override func viewDidLoad() {
        super.viewDidLoad()


    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 0
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return 0
    }


  // MARK : - Status bar
    override var prefersStatusBarHidden: Bool {
        return true
    }

}
