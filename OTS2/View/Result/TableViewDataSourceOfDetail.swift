//
//  TableViewDataSourceOfDetail.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/19/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class TableViewDataSourceOfDetail: NSObject, UITableViewDataSource {
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return Database.instance.Questions.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell: DetailTableViewCell = tableView.dequeueReusableCell(withIdentifier: "DetailTableViewCell", for: indexPath) as! DetailTableViewCell
        if indexPath.row == 0 {
            cell.firstLabel.text = " Questions"
            cell.secondLabel.text = " Notes"
            cell.thirdLabel.text = " Selected Answers"
            cell.playButton.isHidden = true
            cell.backgroundColor = UIColor(red: 230/255, green: 255/255, blue: 230/255, alpha: 1.0)
        } else {
            let passedColor:UIColor = UIColor(red: 204 / 255, green: 255 / 255, blue: 204 / 255, alpha: 1)
            let failedColor:UIColor = UIColor(red: 255 / 255, green: 204 / 255, blue: 204 / 255, alpha: 1)
            
            let question:Question = Database.instance.Questions[indexPath.row - 1]
            
            var numberfPrompt = 0
            
            if let info = ScreeningDataManager.instance.currentInfo() {
                
                if let numOfPrompt = info.num_of_prompt_shown {
                    
                    numberfPrompt += Int(numOfPrompt.count)
                }
                
                cell.question_id = question.id
                let attributedText = NSMutableAttributedString(string: question.question + "\n", attributes: [NSAttributedString.Key.font: UIFont.systemFont(ofSize: 15, weight: .regular), NSAttributedString.Key.foregroundColor: UIColor.black])
                
                attributedText.append(NSAttributedString(string:  "number of prompt: \(numberfPrompt)", attributes: [NSAttributedString.Key.font: UIFont.systemFont(ofSize: 14, weight: .heavy), NSAttributedString.Key.foregroundColor: UIColor.gray]))
                
               /* cell.firstLabel.text = "number of prompt: \(numberfPrompt)" + "\n" + question.question */
                
                cell.firstLabel.attributedText = attributedText
                
                if let answer: Answer = info.find_answer_by_question_id(id: question.id) {
                    
                    cell.secondLabel.text = answer.memo
                    
                    let selectedButtons: [String] = answer.button.map({_ in question.buttons[0].description})
                    
                    cell.thirdLabel.text = selectedButtons.joined(separator: "\n")
                    
                    if answer.result == "Passed" {
                        cell.backgroundColor = passedColor
                    }
                    
                    if answer.result == "Failed" {
                        cell.backgroundColor = failedColor
                    }
                }
            }
         
            cell.playButton.isHidden = true
            cell.showPlayButtonIfNeeded()
        }
        
        return cell
    }


}
