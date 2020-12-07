//
//  ScreenTableViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/29/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import CoreData

class ScreenTableViewController: UITableViewController {
    
    // MARK: - Properties
    var categories: [ScreeningData]?
    let dateFormatter: DateFormatter = {
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle  = .medium
        return dateFormatter
    }()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        categories = ScreeningDataManager.instance.getData()
        ScreeningDataManager.instance.fetchResultController.delegate = self
        tableView.separatorStyle = .none
       
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        ScreeningDataManager.instance.save()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        tableView.reloadData()
    }
    
    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        guard let rowNumber = categories?.count else { return 0}
        return rowNumber
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "ScreenCell", for: indexPath) as! ScreenTableViewCell
        
        // Configure the cell...
        if let dataItem = categories?[indexPath.row] {
            let first_name = dataItem.student_name
            let family_name = dataItem.family_name
            let grade = dataItem.grade
            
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
            
            
<<<<<<< HEAD
//            /*******************************/
            let date_of_birth = dateFormatter.string(from: Date())
            let screenDate = dateFormatter.string(from: Date())
=======
            let date_of_birth = formatter.string(from: Date())
            let screenDate = formatter.string(from: Date())
>>>>>>> swiftUI
            
            cell.date_of_birth_Label.text = date_of_birth
            cell.screening_date_Label.text = screenDate
            
            switch dataItem.target_age {
            case 3:
                cell.age_range_imageView.image = UIImage(named: "SLPS_Age2_3")
                cell.student_age_label.text = "2-3"
            case 5:
                cell.age_range_imageView.image = UIImage(named: "SLPS_Age4_5")
                cell.student_age_label.text = "4-5"
            case 7:
                cell.age_range_imageView.image = UIImage(named: "SLPS_Age6_7")
                cell.student_age_label.text = "6-7"
            case 9:
                cell.age_range_imageView.image = UIImage(named: "SLPS_Age8_9")
                cell.student_age_label.text = "8-9"
            case 10:
                cell.age_range_imageView.image = UIImage(named: "SLPS_Age10+")
                cell.student_age_label.text = "10+"
            default:
                break
            }
        
            switch dataItem.time_limit {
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
        }
        return cell
        
    }
    
    // MARK: - UItableView Delegate
    
    override func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        // Delete the row from the data store
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { (action, sourceView, completionHandler) in
            if let appDelegate = (UIApplication.shared.delegate as? AppDelegate) {
                let context = appDelegate.persistentContainer.viewContext
                let categoryToDelete = ScreeningDataManager.instance.fetchResultController.object(at: indexPath)
                context.delete(categoryToDelete)
                self.categories?.remove(at: indexPath.row)
                self.tableView.deleteRows(at: [indexPath], with: .automatic)
                appDelegate.saveContext()
            }
            self.tableView.reloadData()
            // Call completion handler with true to indicate
            completionHandler(true)
        }
        return UISwipeActionsConfiguration(actions: [deleteAction])
    }
    
    override func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return UITableView.automaticDimension
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        return UITableView.automaticDimension
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let categoryId = categories?[indexPath.row].id else { return }
        load(id: categoryId)
    }
    
    private func load(id: String) {
        
        let next = MainScreenTabBarController()
        next.modalPresentationStyle = .fullScreen
        next.load(id: id)
        present(next, animated: true, completion: nil)
    }

    // MARK: - Actions
    
    @IBAction func exit_pressed(sender: AnyObject) {
        ScreeningDataManager.instance.save()
        tableView.reloadData()
        dismiss(animated: true, completion: nil)
    }
 
   
    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "new" {
            Database.instance.restoreAllQuestions()
            Database.instance.dropExcludedQuestions()
            setEditing(false, animated: false)
        }
    }
    
    
    // MARK: - Status Bar Hidden
    override var prefersStatusBarHidden: Bool {
        true
    }

}


extension ScreenTableViewController: NSFetchedResultsControllerDelegate {
    
    func controllerWillChangeContent(_ controller: NSFetchedResultsController<NSFetchRequestResult>) {
        tableView.beginUpdates()
    }
    
    func controller(_ controller: NSFetchedResultsController<NSFetchRequestResult>, didChange anObject: Any, at indexPath: IndexPath?, for type: NSFetchedResultsChangeType, newIndexPath: IndexPath?) {
        
        switch type {
        
        case .insert:
            if let newIndexPath = newIndexPath {
                tableView.insertRows(at: [newIndexPath], with: .fade)
            }
        case .delete:
            if let newIndexPath = newIndexPath {
                tableView.deleteRows(at: [newIndexPath], with: .fade)
            }
        case .update:
            if let newIndexPath = newIndexPath {
                tableView.reloadRows(at: [newIndexPath], with: .fade)
            }
        default:
            tableView.reloadData()
            
        }
        
        if let fetchedObjects = controller.fetchedObjects {
            categories = fetchedObjects as? [ScreeningData]
        }
    }
    
    func controllerDidChangeContent(_ controller: NSFetchedResultsController<NSFetchRequestResult>) {
        tableView.endUpdates()
    }
}
