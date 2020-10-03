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




    func viewControllerAtIndex(index: Int, storyboard: UIStoryboard) -> BaseQuestionViewController? {

        // pageIndex -> question table
        //TODO: questionTable.count == 0 Will crash
        let questionTable = Database.instance.getQuestionTable()
        
        if questionTable.count == 0
        {
            return nil
        }
        
        let lastPageIndex = Array(questionTable.keys).max()!
        
        if index == lastPageIndex + 1 {
            let vc = storyboard.instantiateViewController(withIdentifier: "CongratulationsViewController") as? CongratulationsViewController
            vc?.pageIndex = index
            return vc
        }

        // Return the data view controller for the given index.
        if (questions.count == 0) || (index > lastPageIndex + 1) {
            return nil
        }

        pageIndex = index

        // questionTable[index] == nil When is not a problem but a notice page
        if let question = questionTable[index] {

            let question_type = question.question_type
            if( available_question_type.contains( question_type ) ) {
                let dataViewController: BaseQuestionViewController
                if( question_type == 3 || question_type == 4 ) {
                    dataViewController = storyboard.instantiateViewController(withIdentifier: "Question3ViewController") as! Question3ViewController
                }
                else {
                    dataViewController = storyboard.instantiateViewController(withIdentifier: "Question\(question_type)ViewController") as! BaseQuestionViewController
                }
                dataViewController.question = question
                dataViewController.pageIndex = index

                put_last_question_badge_if_it_is_the_last_page(dataViewController: dataViewController, index: index)

                return dataViewController
            }
        } else {
            // Notice page
            let dataViewController = storyboard.instantiateViewController(withIdentifier: "AutoRecordedNoticeController") as! AutoRecordedNoticeController


            // Temporarily put in the next question
            if let question = questionTable[index + 1] {
                dataViewController.question = question
                dataViewController.pageIndex = index
                return dataViewController
            }

        }

        return nil
    }



    func put_last_question_badge_if_it_is_the_last_page(dataViewController: BaseQuestionViewController, index: Int) {

        let pageIndexes = Database.instance.getQuestionTable().keys

        if index == pageIndexes.max() {
            let frame = dataViewController.view.frame
            let size = CGFloat(100)

            let x = frame.width - size
            let y = frame.height / 2 - size / 2

            let last_question_image_view = UIImageView(frame: CGRect(x: x, y: y, width: size, height: size))
            last_question_image_view.image = UIImage(named: "last_question")

            dataViewController.view.addSubview(last_question_image_view)
        }
    }

    func indexOfViewController(viewController: BaseQuestionViewController) -> Int {
        // Return the index of the given data view controller.
        // For simplicity, this implementation uses a static array of model objects and the view controller stores the model object; you can therefore use the model object to identify the index.
        return viewController.pageIndex
    }

    // MARK: - Page View Controller Data Source

    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController?{
        var index = self.indexOfViewController(viewController: viewController as! BaseQuestionViewController)
        if (index == 0) || (index == NSNotFound) {
            return nil
        }

        index -= 1

        let storyboard = UIStoryboard(name: "PageView", bundle: nil)
        return self.viewControllerAtIndex(index: index, storyboard: storyboard)
    }

    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        var index = self.indexOfViewController(viewController: viewController as! BaseQuestionViewController)
        if index == NSNotFound {
            return nil
        }

        index += 1
        if index == questions.count {
            return nil
        }

        let storyboard = UIStoryboard(name: "PageView", bundle: nil)
        return self.viewControllerAtIndex(index: index, storyboard: storyboard)
    }

}
