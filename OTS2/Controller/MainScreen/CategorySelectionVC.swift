//
//  CategorySelectionVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/14/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class CategorySelectionVC: UITableViewController {
    
    var categories = [Int: CategoryInfo]()
    
    fileprivate let CATEGORY_CELL_ID = "CategoryCellId"

    override func viewDidLoad() {
        super.viewDidLoad()

        Database.instance.initializeSelectedCategoryIDs()
        let categoryList = Database.instance.getCategoryList()
        self.categories = categoryList
        
        navigationController?.navigationItem.rightBarButtonItem = UIBarButtonItem(title: "next", style: .done, target: self, action: nil)
        
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    override func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let view = UIView()
        view.backgroundColor = #colorLiteral(red: 0.9999126792, green: 1, blue: 0.9998814464, alpha: 1)
        return view
    }
    
    override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 35
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return categories.count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CATEGORY_CELL_ID, for: indexPath) as! CategoryViewCell
        cell.categories = categories
        return cell
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60
    }

    override var prefersStatusBarHidden: Bool {
        true
    }
   
    @IBAction func nextButton_Pressed(_ sender: Any) {
        
        if let info = ScreeningDataManager.instance.new() {
            
            info.grammatical_question_excluded = !ShowGrammaticalQuestions().value as NSNumber
            info.articulation_question_excluded = !ShowArticulationQuestions().value as NSNumber
            info.articulation_question_only = OnlyDoArticulationQuestions().value as NSNumber
            
            Database.instance.pickupQuestions()
            let questions = Database.instance.getQuestions()
            
            for question in questions {
                let answer = Answer.create() 
                
                answer.id = question.id as NSNumber
                
                info.addAnswer(answer: answer)
            
                // This is where the selected age and time limit values are saved
                info.target_age = Database.instance.target_age as NSNumber
                info.time_limit = Database.instance.time_limit as NSNumber
                
                print(info.target_age)
                print(info.time_limit)
                
                info.removed_categories_id = Database.instance.removed_category_id
                ScreeningDataManager.instance.save()
                
               /* let vc = MainScreenTabBarController()
                let nav = UINavigationController(rootViewController: vc)
                nav.modalPresentationStyle = .fullScreen
                present(nav, animated: true, completion: nil) */
                navigationController?.popToRootViewController(animated: true)
//                dismiss(animated: true, completion: nil)
            }
        }
    }
}
