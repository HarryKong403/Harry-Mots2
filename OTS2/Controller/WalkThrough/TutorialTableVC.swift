//
//  TutorialTableVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/29/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class TutorialTableVC: UITableViewController {
    
    fileprivate let tutorial_List = ["Preface", "Loading Screen", "Getting Started", "Main Screen", "Screening Mode", "Result"]

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return tutorial_List.count
    }

   
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)

        // Configure the cell...
        cell.textLabel?.text = tutorial_List[indexPath.row]
        switch indexPath.row {
        case 0:
            print("Show Preface")
        case 1:
            print("Loading Screen")
        case 2:
            print("Getting Started")
        case 3:
            print("Main Screen")
        case 4:
            print("Screening Mode")
        case 5:
            print("Result")
        default:
            print("Preface")
        }

        return cell
    }
   

    override func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return "Thank you for downloadin OTS2"
    }
    
    override func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let label = UILabel()
        label.text = "Thank you for downloading OTS2 🥰"
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 25, weight: .medium)
        label.textColor = .gray
        label.backgroundColor = UIColor.green.withAlphaComponent(0.1)
        return label
    }
   
    override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 80
    }
}
