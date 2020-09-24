//
//  ScreeningCategoriesViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/22/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class ScreeningCategoriesTableViewController: UITableViewController {
    
    // MARK: - Categories
    @IBOutlet var categories_switch: [UISwitch]!

        @IBOutlet weak var nextButton: UIBarButtonItem!
      

    // MARK: - Lifecycle
        override func viewDidLoad() {
            super.viewDidLoad()

            tableView.separatorStyle = .none
            nextButton.isEnabled = false
            Database.instance.initializeSelectedCategoryIDs()

        }
    
    // MARK: - Actions
    @IBAction func moveToScreeningMain(_ sender: UIBarButtonItem) {
        let storyboard: UIStoryboard = UIStoryboard(name: "Screen", bundle: nil)
        let nav = storyboard.instantiateInitialViewController()
        
        
        
        nav?.modalPresentationStyle = .fullScreen
        present(nav!, animated: true, completion: nil)
    }
    
    @IBAction func switch_Selected(sender: UISwitch) {
        nextButton.isEnabled = true
        if let selectedIndex = tableView.indexPathForSelectedRow {
            if sender.isOn == true {
                Database.instance.addSelectedCategory(category_id: selectedIndex.row)
            } else if sender.isOn == false {
                Database.instance.removeSelectedCategory(category_id: selectedIndex.row)
            }
        }
    }
    
    // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }
}



