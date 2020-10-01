//
//  ModelController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/1/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit


class ModelController: NSObject, UIPageViewControllerDataSource {
    
    var questions = Database.instance.getQuestions()
    var pageIndex = 0
    var available_question_type = Set<Int>()
    var parent = UIViewController()
    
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
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        return nil
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        return nil
    }
    
}
