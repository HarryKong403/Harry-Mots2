//
//  TutorialTableVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/29/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class TutorialTableVC: UIViewController, UITableViewDataSource, UITableViewDelegate {
  
    var gspageHeadings = [
        "To enter a new screening profile, tap the New button.",
        "This screen enables the clinician to quickly select Age Range, and later put in the exact birthday.",
        "You can choose time limits for screening from 10 minutes up to Unlimited.",
        "You can enable and disable categories of questions that you want to use.",
        "On the Recent Screening Data page the two icons in every row would be the Time Limit and the Age Range that you've selected."
    ]
    var gspageImages = [
        "tutorial(new)",
        "tutorial(selectage)",
        "tutorial(selecttimelimit)",
        "tutorial(selectcategory)",
        "recent_screening_data"
    ]
    var gspageSubHeadings = [
        "",
        "Selecting the 2-3 years button, will filter out questions that are typically above the age range.",
        "If you choose Unlimited, all the questions will be shown for that age range. By selecting  a time limit, the App will let you choose categories of questions that would be within the selected time frame.",
        "7 / 9 means that 6 out of 9 questions will be selected. If you desire criterion based screening then for consistency always select Unlimited. If you have selected Unlimited time frame, the Select Screening Categories page will not appear.",
        ""
    ]
    
   
    @IBOutlet weak var tutorial_TB: UITableView!
    
    @IBOutlet weak var footer_View: UIView!
    
    fileprivate let tutorial_List = ["Preface", "Loading Screen", "Getting Started", "Main Screen", "Screening Mode", "Result"]
    
    fileprivate let footerLabel: UILabel = {
        let label = UILabel()
        label.text = "Neuro Leap Corp"
        label.textColor = UIColor.white
        label.backgroundColor = #colorLiteral(red: 0.2029162943, green: 0.3836544156, blue: 0.184253782, alpha: 1)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        label.heightAnchor.constraint(equalToConstant: 150).isActive = true
        label.font = UIFont.systemFont(ofSize: 25, weight: .medium)
        return label
    }()
  
    
    override func viewDidLoad() {
        super.viewDidLoad()

        
        tutorial_TB.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        tutorial_TB.separatorStyle = .none
        tutorial_TB.backgroundColor = #colorLiteral(red: 0.1305671036, green: 0.2172281146, blue: 0.0660071224, alpha: 1)

        tutorial_TB.dataSource = self
        tutorial_TB.delegate = self
        
        footer_View.addSubview(footerLabel)
        NSLayoutConstraint.activate([
            footerLabel.topAnchor.constraint(equalTo: footer_View.topAnchor),
            footerLabel.leadingAnchor.constraint(equalTo: footer_View.leadingAnchor),
            footerLabel.trailingAnchor.constraint(equalTo: footer_View.trailingAnchor),
            footerLabel.bottomAnchor.constraint(equalTo: footer_View.bottomAnchor)
        ])
      
    }

    // MARK: - Table view data source

     func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return tutorial_List.count
    }

   
     func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)

        // Configure the cell...
        cell.textLabel?.text = tutorial_List[indexPath.row]

        cell.textLabel?.textColor = UIColor.white
        cell.textLabel?.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        cell.backgroundColor = #colorLiteral(red: 0.1305671036, green: 0.2172281146, blue: 0.0660071224, alpha: 1)
        return cell
    }
   
    
     func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let label = UILabel()
        let attributedText = NSMutableAttributedString(string: "Thank you for downloading this App", attributes: [NSAttributedString.Key.font: UIFont.systemFont(ofSize: 25, weight: .medium), NSAttributedString.Key.foregroundColor: UIColor.white])
        attributedText.append(NSAttributedString(string: "\nPlease select each category to learn how it works", attributes: [NSAttributedString.Key.font: UIFont.systemFont(ofSize: 14, weight: .medium), NSAttributedString.Key.foregroundColor: UIColor.white]))
        label.attributedText = attributedText
        label.textAlignment = .center
        label.numberOfLines = 0
        label.backgroundColor = #colorLiteral(red: 0.2029162943, green: 0.3836544156, blue: 0.184253782, alpha: 1)
        return label
    }
   
     func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 150
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        tableView.cellForRow(at: indexPath)?.textLabel?.textColor = #colorLiteral(red: 0.1294117719, green: 0.2156862766, blue: 0.06666667014, alpha: 1)
        
        switch indexPath.row {
        case 0:
            print("Show Preface")
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            if let walkthroughViewController = storyboard.instantiateViewController(withIdentifier: "WalkThroughViewController") as? WalkThroughViewController {
                walkthroughViewController.modalPresentationStyle = .fullScreen
                present(walkthroughViewController, animated: true, completion: nil)
            }
            
        case 1:
            print("Loading Screen")
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            if let walkthroughViewController = storyboard.instantiateViewController(withIdentifier: "LoadingWalkVC") as? LoadingWalkVC {
                walkthroughViewController.modalPresentationStyle = .fullScreen
                present(walkthroughViewController, animated: true, completion: nil)
            }
            
        case 2:
            print("Getting Started")
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            if let walkthroughViewController = storyboard.instantiateViewController(withIdentifier: "GettingStartedVC") as? GettingStartedVC {
                walkthroughViewController.modalPresentationStyle = .fullScreen
                present(walkthroughViewController, animated: true, completion: nil)
            }
            
        case 3:
            print("Main Screen")
        case 4:
            print("Screening Mode")
        case 5:
            print("Result")
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            if let walkthroughViewController = storyboard.instantiateViewController(withIdentifier: "ResultVC") as? ResultVC {
                walkthroughViewController.modalPresentationStyle = .fullScreen
                present(walkthroughViewController, animated: true, completion: nil)
            }
        default:
            print("Preface")
        }
    }
    
    func tableView(_ tableView: UITableView, didDeselectRowAt indexPath: IndexPath) {
        tableView.cellForRow(at: indexPath)?.textLabel?.textColor = .white
    }
  

}
