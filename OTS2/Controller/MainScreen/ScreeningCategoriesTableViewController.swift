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
        
        initializeForm()
        
    }
    
    fileprivate func initializeForm() {
        tableView.separatorStyle = .none
        nextButton.isEnabled = false
        Database.instance.initializeSelectedCategoryIDs()
        categories_switch.forEach { (category) in
            if let selectedIndex = tableView.indexPathForSelectedRow {
                if category.isOn == true {
                    Database.instance.addSelectedCategory(category_id: selectedIndex.row)
                } else if category.isOn == false {
                    Database.instance.removeSelectedCategory(category_id: selectedIndex.row)
                }
            }
        }
    }
    
    
    // MARK: - Actions
    @IBAction func moveToScreeningMain(_ sender: UIBarButtonItem) {
        let storyboard: UIStoryboard = UIStoryboard(name: "Screen", bundle: nil)
        let nav = storyboard.instantiateInitialViewController()
        
        if let info = ScreeningDataManager.instance.new() {
            info.grammatical_question_excluded = !ShowGrammaticalQuestions().value
            info.articulation_question_excluded = !ShowArticulationQuestions().value
            info.articulation_question_only = !OnlyDoArticulationQuestions().value
            
            
            Database.instance.pickupQuestions()
            let questions = Database.instance.getQuestions()
            
            for question in questions {
                let answer = Answer.create()
                answer.id = question.id as NSNumber
                
                info.addAnswer(answer: answer)
            }
            
            // This is where the selected age and time limit values are saved
            info.target_age = Database.instance.target_age as NSNumber
            info.time_limit = Database.instance.time_limit as NSNumber
            
            print(info.target_age)
            print(info.time_limit)
            
            info.removed_categories_id = Database.instance.removed_category_id
            ScreeningDataManager.instance.save()
        }
        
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



