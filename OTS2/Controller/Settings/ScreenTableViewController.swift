//
//  ScreenTableViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/22/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class ScreenTableViewController: UITableViewController {

    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.separatorStyle = .none
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return ScreeningDataManager.instance.getData().count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ScreenCell", for: indexPath) as! ScreenTableViewCell
        
        // Configure the cell...
        let recent = ScreeningDataManager.instance.getData()
        let data = recent[indexPath.row]
        let first_name = data.student_name
        let family_name = data.family_name
        let grade = data.grade
        
        var name = ""
        if family_name.isEmpty == true {
            name = first_name
        } else {
            name = first_name + " " + family_name
        }
        
        if grade.isEmpty != true {
            cell.student_name_label.text = name + "-" + grade
        } else {
            cell.student_name_label.text = name
        }
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        
        let date_of_birth = formatter.string(from: data.date_of_birth)
        let screenDate = formatter.string(from: data.screening_date)
        
        cell.date_of_birth_Label.text = date_of_birth
        cell.screening_date_Label.text = screenDate
        
        switch data.target_age {
            case 3:
                cell.age_range_imageView.image = UIImage(named: "SLPS_Age2_3")
            case 5:
                cell.age_range_imageView.image = UIImage(named: "SLPS_Age4_5")
            case 7:
                cell.age_range_imageView.image = UIImage(named: "SLPS_Age6_7")
            case 9:
                cell.age_range_imageView.image = UIImage(named: "SLPS_Age8_9")
            case 10:
                cell.age_range_imageView.image = UIImage(named: "SLPS_Age10+")
            default:
                break
        }
        
        switch data.time_limit {
            case 5:
                cell.time_limit_imageView.image = UIImage(named: "5min")
            case 10:
                cell.time_limit_imageView.image = UIImage(named: "10min")
            case 20:
                cell.time_limit_imageView.image = UIImage(named: "20min")
            case 30:
                cell.time_limit_imageView.image = UIImage(named: "30min")
            default:
                cell.time_limit_imageView.image = UIImage(named: "unlimited")
                break
            }
        
        return cell
    }
    


    // MARK: - Actions
    
    @IBAction func unwindToLoad(segue: UIStoryboardSegue) {
        ScreeningDataManager.instance.save()
        tableView.reloadData()
    }
 
 
   // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }

}
