//
//  ScreeningCategoriesViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/22/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class ScreeningCategoriesTableViewController: UITableViewController {

        @IBOutlet weak var nextButton: UIBarButtonItem!
      

        override func viewDidLoad() {
            super.viewDidLoad()

            tableView.separatorStyle = .none
        }
    
    
    @IBAction func moveToScreeningMain(_ sender: UIBarButtonItem) {
        let storyboard: UIStoryboard = UIStoryboard(name: "Screen", bundle: nil)
        let nav = storyboard.instantiateInitialViewController()
        
        
        
        nav?.modalPresentationStyle = .fullScreen
        present(nav!, animated: true, completion: nil)
    }
    
    
    // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }
}



