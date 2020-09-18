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
    
    @IBOutlet var graph_generation_button: [UIButton]!
    
    

   
    var category_buttonIsActive = true
    var graphs_buttonIsActive = true
    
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
    
    // MARK: - Actions
    
    @IBAction func category_button_pressed(sender: UIButton) {
       
        category_buttonIsActive = !category_buttonIsActive
        let image = category_buttonIsActive ? "checkmark.square" : "square"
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
    
    @IBAction func graph_generation_button_Pressed(sender: UIButton) {
        
        graphs_buttonIsActive = !graphs_buttonIsActive
        let image = graphs_buttonIsActive ? "checkmark.square" : "square"
        switch sender.tag {
        case 0...26:
            sender.setImage(UIImage(named: image), for: .normal)
        default:
            return
        }
        
    }
    
    @IBAction func generate_Report(sender: UIBarButtonItem) {
        performSegue(withIdentifier: "ShowReport", sender: nil)
    }
    
    // MARK: - Status bar
    
}
