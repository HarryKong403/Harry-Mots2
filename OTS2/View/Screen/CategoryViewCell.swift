//
//  CategoryViewCell.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/14/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class CategoryViewCell: UITableViewCell {
    
    var categories: [Int: CategoryInfo]? {
        didSet {
            
            Database.instance.initializeSelectedCategoryIDs()
            let categoryList = Database.instance.getCategoryList()
            categories = categoryList
            categories?.forEach({ (keys) in
                category_nameLabel.text = Database.instance.getTitle(id: keys.key)
            })
        }
    }
    
    @IBOutlet var category_nameLabel: UILabel!
    @IBOutlet var category_Switch: UISwitch!

    override func awakeFromNib() {
        super.awakeFromNib()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    @IBAction func Category_Switch_Pressed(_ sender: UISwitch) {
        
        guard let categoryList = categories else { return }
        
        for (key, value) in Array(categoryList).sorted(by: {$0.0 < $1.0}) {
            if (value.num != 0) {
//                sender.title = Database.instance.getTitle(id: key)
                if sender.isOn == true {
                    Database.instance.addSelectedCategory(category_id: key)
//                    sender.title = Database.instance.getTitle(id: key)
                } else {
                    Database.instance.removeSelectedCategory(category_id: key)
//                    sender.title = Database.instance.getTitle(id: key)
                }
                
            }
        }
    }
}
