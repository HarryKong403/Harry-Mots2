//
//  CustomDataSourcePageVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/4/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class CustomDataSourcePageVC: NSObject {
    
    var questions = Database.instance.getQuestions()
    var pageIndex = 0
    var available_question_type = Set<Int>()
    var parent = UIViewController()
    
    // MARK: - LifeCycle
    override init() {
        super.init()
        
        available_question_type.insert(0)
        available_question_type.insert(1)
        available_question_type.insert(2)
        available_question_type.insert(3)
        available_question_type.insert(4)
        available_question_type.insert(5)
        available_question_type.insert(6)
        available_question_type.insert(7)
        available_question_type.insert(8)
        available_question_type.insert(9)
        available_question_type.insert(10)
        available_question_type.insert(11)
        available_question_type.insert(12)
        available_question_type.insert(13)
        available_question_type.insert(14)
        available_question_type.insert(15)
        available_question_type.insert(16)
    }
    
    func viewControllerPage(at index: Int, storyboard: UIStoryboard) -> QuestionBaseVC? {
        
        let questionsTable = Database.instance.getQuestionTable()
        
        if questionsTable.count == 0 {
            return nil
        }
        
        guard let lastPageIndex = Array(questionsTable.keys).max() else { return nil }
        
        if index == lastPageIndex + 1 {
            let lastVC = storyboard.instantiateViewController(withIdentifier: "CongratulationsVC") as? QuestionBaseVC
            lastVC?.pageIndex = index
            return lastVC
        }
        
        if (questions.count == 0) || (index > lastPageIndex + 1) {
            return nil
        }
        
        pageIndex = index
        
        if let question = questionsTable[index] {
            
            let question_type = question.question_type
            if available_question_type.contains(question_type) {
                
                let dataVC: QuestionBaseVC
                
                if (question_type == 3 || question_type == 4) {
                     dataVC = storyboard.instantiateViewController(withIdentifier: "Question3VC") as! QuestionBaseVC 
                } else {
                    dataVC = storyboard.instantiateViewController(withIdentifier: "Question\(question_type)VC") as! QuestionBaseVC
                }
                
                dataVC.question = question
                dataVC.pageIndex = index
                
                put_last_question_badge_if_it_is_the_last_page(dataVC, at: index)
                
                return dataVC
            }
            
        } else {
            
            let dataVC = storyboard.instantiateViewController(withIdentifier: "AutoRecordedNoticeVC") as! QuestionBaseVC
            
            if let question = questionsTable[index + 1] {
                
                dataVC.question = question
                dataVC.pageIndex = index
                
                return dataVC
            }
        }
        return nil
    }
    
    func put_last_question_badge_if_it_is_the_last_page(_ dataViewController: QuestionBaseVC, at index: Int) {

        let pageIndexes = Database.instance.getQuestionTable().keys

        if index == pageIndexes.max() {
            let frame = dataViewController.view.frame
            let size = CGFloat(100)

            let x = frame.width - size
            let y = frame.height / 2 - size / 2

            let last_question_image_view = UIImageView(frame: CGRect(x: x, y: y, width: size, height: size))
            last_question_image_view.image = UIImage(named: "questionmark.diamond")?.withRenderingMode(.alwaysOriginal)

            dataViewController.view.addSubview(last_question_image_view)
        }
    }
    
    func indexOFVC(_ viewController: QuestionBaseVC) -> Int {
        return viewController.pageIndex
    }
}

extension CustomDataSourcePageVC : UIPageViewControllerDataSource {
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        
        var index = indexOFVC(viewController as! QuestionBaseVC)
        
        if (index == 0 || index == NSNotFound) {
            return nil
        }
        
        index -= 1
        
        let storyboard = UIStoryboard(name: "PageView", bundle: nil)
        
        return self.viewControllerPage(at: index, storyboard: storyboard)
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        
        var index = indexOFVC(viewController as! QuestionBaseVC)
        
        if index == NSNotFound {
            return nil
        }
        
        index += 1
        
        if index == questions.count {
            return nil
        }
        
        let storyboard = UIStoryboard(name: "PageView", bundle: nil)
        return self.viewControllerPage(at: index, storyboard: storyboard)
    }
}
