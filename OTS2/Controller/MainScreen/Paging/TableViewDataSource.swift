//
//  TableViewDataSource.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/2/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//
import UIKit

class TableViewDataSource: NSObject, UITableViewDelegate, UITableViewDataSource {
    
    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell3_4VC", for: indexPath)
        
        if question.buttons.count >= indexPath.row {
            if let image = UIImage(named: question.buttons[indexPath.row].picture)?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal) {
                cell.imageView?.image = image
            }
            
            cell.textLabel?.font = UIFont(name: "Avenir Next", size: 24)
            cell.textLabel?.text = question.buttons[indexPath.row].description
        }
        
        if let items = ScreeningDataManager.instance.currentInfo()?.find_answer_by_question_id(id: question.id)?.button {
            
            if items.firstIndex(of: indexPath.row + 1) != nil {
                
                if( question.max_selection == 1 ) {
                    let checkmark = CheckMark(frame: CGRect(x: 0, y: 0, width: 30, height: 30))
                    checkmark.number = -1
                    checkmark.checked = true
                    checkmark.isOpaque = false
                    checkmark.backgroundColor = UIColor(white: 1.0, alpha: 0.0)
                    cell.accessoryView = checkmark
                } else {
                    //                    checkmark.number = index
                    let myLabel: UILabel = UILabel(frame: CGRect(x: 0, y: 0, width: 20, height: 20))
                    myLabel.text = "X"
                    myLabel.textColor = UIColor.red
                    cell.accessoryView = myLabel
                }
            } else {
                cell.accessoryView = nil
            }
        }
        
        return cell
    }
    
    var question = Question()
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return question.buttons.count
    }
    
    private func tableView(tableView: UITableView, heightForRowAtIndexPath indexPath: IndexPath) -> CGFloat {
        return CGFloat(tableView.frame.height) / CGFloat(question.buttons.count)
    }
    
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let max_selection = question.max_selection
        
        if let items = ScreeningDataManager.instance.currentInfo()?.find_answer_by_question_id(id: question.id)?.button {
            var queue = Queue()
            queue.items = items
            
            // if the selected item is already selected, unselect the item.
            if let index = queue.items.firstIndex(of: indexPath.row + 1) {
                queue.items.remove(at: index)
            } else {
                queue.append(item: indexPath.row + 1)
            }
            
            while queue.count > max_selection {
                _ = queue.shift()
            }
            
            ScreeningDataManager.instance.currentInfo()?.find_answer_by_question_id(id: question.id)?.button = queue.items
            
            tableView.reloadData()
        }
    }
}

