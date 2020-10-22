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
                let numOfPrompt = info.numberOfResponse(categoryID: question.id)
                
                numberfPrompt += Int(numOfPrompt.total)
                
                cell.question_id = question.id
                
                cell.firstLabel.text = "number of prompt: \(numberfPrompt)" + "\n" + question.question
                
                if let answer: Answer = info.find_answer_by_question_id(id: question.id) {
                    
                    cell.secondLabel.text = answer.memo
                    
                    let selectedButtons: [String] = answer.button.map({$0 - 1}).map({question.buttons[0].description})
                    
                    cell.thirdLabel.text = selectedButtons.joined(separator: "\n")
                }
            }
            
        }
        
        return cell
    }

}
