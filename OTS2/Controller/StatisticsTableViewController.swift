//
//  StatisticsTableViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/13/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class StatisticsTableViewController: UITableViewController {
    
    @IBOutlet var receptive_Language_Button: UIButton!
    @IBOutlet var grammatical_Button: UIButton!
    @IBOutlet var articulate_Button: UIButton!
    
    

   
    var buttonIsActive = true
    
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
    
    @IBAction func category_button_pressed(sender: UIButton) {
       
        buttonIsActive = !buttonIsActive
        let image = buttonIsActive ? "checkmark.square" : "square"
        switch sender.tag {
        case 0:
            sender.setImage(UIImage(named: image), for: .normal)
        case 1:
            sender.setImage(UIImage(named: image), for: .normal)
        case 2:
            sender.setImage(UIImage(named: image), for: .normal)
        default:
            print("errooooooor")
            return
        }
        
    }
}
