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

        tableView.separatorStyle = .none
    }

 // MARK: - TableView Delegate
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }

  // MARK : - Status bar
    override var prefersStatusBarHidden: Bool {
        return true
    }

}
