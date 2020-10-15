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

    @IBOutlet var sort_Button: UIBarButtonItem!
    
    // MARK: - Properties
    var editButton = UIBarButtonItem()
    var exitButton = UIBarButtonItem()
    var deleteButton = UIBarButtonItem()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

//        ScreeningDataManager.instance.fetchResultController?.delegate = self
        addEditButton()
        tableView.separatorStyle = .none
        exitButton = navigationItem.leftBarButtonItem!
        deleteButton = UIBarButtonItem(title: "Delete", style: .plain, target: self, action: #selector(deleteSelectedRows(sender:)))
        updateButtonsToMatchTableState()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        ScreeningDataManager.instance.save()
        sort_kind()
        updateButtonsToMatchTableState()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        tableView.reloadData()
    }
    
    
    // MARK: - Editngs
    
    fileprivate func addEditButton() {
        editButton = editButtonItem
        navigationItem.rightBarButtonItems?.append(editButton)
        tableView.allowsMultipleSelectionDuringEditing = true
        tableView.allowsSelectionDuringEditing = true
    }
    
    fileprivate func updateButtonsToMatchTableState() {
        if tableView.isEditing {
            updateDeleteButtonTitle()

            navigationItem.leftBarButtonItem = deleteButton
        } else {
            // Not in editing mode.
            // does not show delete button but exit button
            navigationItem.leftBarButtonItem = exitButton

            // Show the edit button, but disable the edit button if there's nothing to edit.
            let items = ScreeningDataManager.instance.getData().count
            if (items > 0) {
                self.editButton.isEnabled = true
            } else {
                self.editButton.isEnabled = false
            }
        }
    }
    
    fileprivate func updateDeleteButtonTitle() {
        
        // Update the delete button's title, based on how many items are selected
        let optional_Selected_Rows = tableView.indexPathsForSelectedRows
        let items = ScreeningDataManager.instance.getData().count
        
        if items == 0 {
            deleteButton.isEnabled = false
            setEditing(false, animated: true)
        } else {
            deleteButton.isEnabled = true
        }
        
        if let selectedRows = optional_Selected_Rows {
            let allItemsAreSelectedRows = selectedRows.count == items
            let notItemsAreSelected = selectedRows.count == 0
            
            if (allItemsAreSelectedRows || notItemsAreSelected) {
                self.deleteButton.title = "Delete All"
            } else {
                self.deleteButton.title = "Delete (\(selectedRows.count))"
            }
        } else {
            self.deleteButton.title = "Delete All"
        }
    }
    
    override func setEditing(_ editing: Bool, animated: Bool) {
        super.setEditing(editing, animated: animated)
        tableView.setEditing(editing, animated: true)
        updateButtonsToMatchTableState()
    }
    
    // Start building MainScreen
    private func load(id: String) {
        let storyboard: UIStoryboard = UIStoryboard(name: "MainScreen", bundle: nil)
        let next = storyboard.instantiateViewController(withIdentifier: "MainScreenTabBarController") as! MainScreenTabBarController
        next.modalPresentationStyle = .fullScreen
        present(next, animated: true, completion: nil)
    }
    
    @objc internal func deleteSelectedRows(sender: UIButton) {
        let optional_selectedRows = tableView.indexPathsForSelectedRows

        if let selectedRows = optional_selectedRows {
            // Erase only the selected row

            let data = ScreeningDataManager.instance.getData()
            var id_to_Erase = [String]()

            for indexPath in selectedRows {
                id_to_Erase.append(data[indexPath.row].id!)
            }

            for id in id_to_Erase {
                ScreeningDataManager.instance.deleteRecord(identifier: id)
            }

            tableView.beginUpdates()
            tableView.deleteRows(at: selectedRows, with: UITableView.RowAnimation.automatic)
            tableView.endUpdates()

            tableView.reloadData()
        } else {
            // Erase everything
            let getData = ScreeningDataManager.instance.getData()
            for data in getData {
                ScreeningDataManager.instance.deleteRecord(identifier: data.id!)
            }

            tableView.reloadData()
        }

        updateDeleteButtonTitle()
    }
    
    func createAlert() {
        let alert = UIAlertController(title: "For your convenience we offer you to see the screening results and statistics on a secure website. If you approve that the screening results be uploaded to NeuroLeap's secure data server, please share your email address below. As an added complimentary service, NeuroLeap also offers to send email updates regarding our new products", message: "To view our Terms and Conditions, please visit the bottom of the 'About Us' page on the App's home screen.", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        
        alert.addTextField(configurationHandler: { textField in
            textField.placeholder = "Enter your email here..."
        })
        
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
        }))
        
        self.present(alert, animated: true)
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
        if family_name!.isEmpty == true {
            name = first_name!
        } else {
            name = first_name! + " " + family_name!
        }
        
        if grade!.isEmpty != true {
            cell.student_name_label.text = name + "-" + grade!
        } else {
            cell.student_name_label.text = name
        }
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        
        let date_of_birth = formatter.string(from: data.date_of_birth ?? Date())
        let screenDate = formatter.string(from: data.screening_date ?? Date())
        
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
    

    // MARK: - UItableView Delegate
    override func tableView(_ tableView: UITableView, didDeselectRowAt indexPath: IndexPath) {
        updateDeleteButtonTitle()
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if isEditing {
            updateButtonsToMatchTableState()
        } else {
            let getData = ScreeningDataManager.instance.getData()
            load(id: getData[indexPath.row].id!)
        }
    }
    
    override func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    override func tableView(_ tableView: UITableView, editingStyleForRowAt indexPath: IndexPath) -> UITableViewCell.EditingStyle {
        if tableView.isEditing {
            return UITableViewCell.EditingStyle.delete
        } else {
            return UITableViewCell.EditingStyle.none
        }
    }

    // MARK: - Actions
    
    @IBAction func exit_pressed(sender: AnyObject) {
        ScreeningDataManager.instance.save()
        tableView.reloadData()
        dismiss(animated: true, completion: nil)
    }
 
    fileprivate func sort_kind() {
        
        let sortKind = SortInLoadingScreen().value
        
        switch (sortKind) {
        case "First Name":
            sort_Button.title = "Sort by first name"
            SortInLoadingScreen().value = "First Name"
            ScreeningDataManager.instance.sortType = sortBy.first_name
            tableView.reloadData()
            
        case "Last Name":
            sort_Button.title = "Sort by last name"
            SortInLoadingScreen().value = "Family Name"
            ScreeningDataManager.instance.sortType = sortBy.family_name
            tableView.reloadData()
            
        case "Birthday":
            sort_Button.title = "Sort by birthday"
            SortInLoadingScreen().value = "Birthday"
            ScreeningDataManager.instance.sortType = sortBy.birthday
            tableView.reloadData()
            
        case "Grade":
            sort_Button.title = "Sort by grade"
            SortInLoadingScreen().value = "Grade"
            ScreeningDataManager.instance.sortType = sortBy.grade
            tableView.reloadData()
            
        case "Dates":
            sort_Button.title = "Sort by dates"
            SortInLoadingScreen().value = "Dates"
            ScreeningDataManager.instance.sortType = sortBy.dates
            tableView.reloadData()
        default:
            break
        }
    }
    
    @IBAction func sort_pressed(sender: AnyObject) {

        sort_kind()
    }
    
    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "new" {
            Database.instance.restoreAllQuestions()
            Database.instance.dropExcludedQuestions()
            setEditing(false, animated: false)
        }
    }
 
   // MARK: - Status bar
    override var prefersStatusBarHidden: Bool {
        true
    }

}


//extension ScreenTableViewController: NSFetchedResultsControllerDelegate {
//    
//}
