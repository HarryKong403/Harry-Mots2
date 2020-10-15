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
        
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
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
   
}
