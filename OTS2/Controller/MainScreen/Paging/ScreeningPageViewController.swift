//
//  ScreeningPageViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/25/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class ScreeningPageViewController: UIViewController, UIPageViewControllerDelegate {
    
    
    // MARK: - Properties
    let pageController = UIPageViewController(transitionStyle: .scroll, navigationOrientation: .horizontal, options: nil)
    var pageIndex = 0
    var lastOpennedCategory = ""
    var dateWhenCurrentCategoryIsOpen = Date()
    
    var modelController: ModelController {
        // Return the model controller object, creating it if necessary.
        // In more complex implementations, the model controller may be passed to the view controller.
        if _modelController == nil {
            _modelController = ModelController()
            _modelController?.parent = self
        }
        return _modelController!
    }

    var _modelController: ModelController? = nil
    
    
    // MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.pageController.delegate = self
        self.pageController.dataSource = self.modelController
        
    }
    
    
    func startStopWatch(question: Question) {
        if lastOpennedCategory.isEmpty {
            // empty, start from now
            dateWhenCurrentCategoryIsOpen = Date()
            lastOpennedCategory = question.category_name
        } else {
            // not empty, already screening
            if lastOpennedCategory != question.category_name {
                stopStopWatch()
                //update categories after registering time
                lastOpennedCategory = question.category_name
                dateWhenCurrentCategoryIsOpen = Date()
            }
        }
    }

    
    func stopStopWatch() {
        // stop previous timer and start a new timer
        let elapsed_time = Int(Date().timeIntervalSince(dateWhenCurrentCategoryIsOpen as Date))
        
        if !lastOpennedCategory.isEmpty {
            if let info = ScreeningDataManager.instance.currentInfo() {
                if info.elapsed_time_dic[lastOpennedCategory] == nil {
                    // nil, Register for the first time
                    info.elapsed_time_dic[lastOpennedCategory] = elapsed_time
                } else {
                    // Registered, add time to date
                    info.elapsed_time_dic[lastOpennedCategory]! += elapsed_time
                }
            }
        }
        lastOpennedCategory = String()
    }
    
    var lastOpennedCategoryID = -1
    
    func toggleAutoRecording(vc: BaseQuestionViewController) {
        // auto recoridng
        if vc.question.auto_recording == "yes" {
            
            //TODO: I want to push these functions into Audio Recorder 2
            
            let recorder = AudioRecorder2.instance
            
            if recorder.recording == true {
                // Recording on a page that needs to be recorded
                
                // If the category ID changes, interrupt once and start a new recording
                if lastOpennedCategoryID != vc.question.category_id {
                    recorder.stop()
                    
                    lastOpennedCategoryID = vc.question.category_id
                    recorder.record(category_name: vc.question.category_name)
                }
                
            } else {
                // Start recording if you haven't recorded on the page you need to record
                
                // Save the category ID to start recording
                lastOpennedCategoryID = vc.question.category_id
                recorder.record(category_name: vc.question.category_name)
            }
            
        } else {
            
            
            let recorder = AudioRecorder2.instance
            if recorder.recording == true {
                // Stop if recording is on a page that does not need to be recorded
                recorder.stop()
                lastOpennedCategoryID = -1
            }
            
        }
    }


    @objc func enterForeground() {
        // resume stop watch
        dateWhenCurrentCategoryIsOpen = Date()
    }
    
    func pageMoved(vc: BaseQuestionViewController) {

        switch vc {
        case is CongratulationsViewController:
            parent?.title = "Congratulations"
        default:
            // pageIndex -> question のテーブル
            let questionTable = Database.instance.getQuestionTable()
            let lastPageIndex = Array(questionTable.keys).max()!
            parent?.title = "Page Index = \(vc.pageIndex + 1)/\(lastPageIndex + 1), ID = \(vc.question.id)"
        }


        startStopWatch(question: vc.question)

        if AudioRecordingValue().value == true {
            toggleAutoRecording(vc: vc)
        }
    }

    
    func movePage(page: Int) {
        pageIndex = page

        let storyboard: UIStoryboard = UIStoryboard(name: "PageView", bundle: nil)
        if let startingViewController = self.modelController.viewControllerAtIndex(index: page, storyboard: storyboard) {
            pageMoved(vc: startingViewController)

            // If you start it and have never seen Screening, it is not initialized and nil
            let viewControllers = [startingViewController]
            self.pageViewController.setViewControllers(viewControllers, direction: .forward, animated: false, completion: { done in })
        }
    }
    
    
    
    func nextPage() {
        let currentViewController = pageViewController.viewControllers![0] as! BaseQuestionViewController
        let pageIndex = currentViewController.pageIndex
        movePage(page: pageIndex + 1)
    }
}
