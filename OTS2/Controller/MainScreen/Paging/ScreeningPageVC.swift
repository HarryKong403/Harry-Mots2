//
//  ScreeningViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/2/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class ScreeningPageVC: UIViewController {
    
    let pageVC = UIPageViewController(transitionStyle: .scroll, navigationOrientation: .horizontal, options: nil)
    var pageIndex = 0
    
    var _customDataSourcePageVC: CustomDataSourcePageVC?
    
    var customDataSourcePageVC: CustomDataSourcePageVC {
        if _customDataSourcePageVC == nil {
            _customDataSourcePageVC = CustomDataSourcePageVC()
            _customDataSourcePageVC?.parent = self
        }
        
        return _customDataSourcePageVC!
    }
    
    // MARK: - LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Back", style: .plain, target: self, action: #selector(handleBackButton))
        
        self.pageVC.delegate = self
        self.pageVC.dataSource = self.customDataSourcePageVC
        
        let storyboard: UIStoryboard = UIStoryboard(name: "PageView", bundle: nil)
        guard let staringVC = self.customDataSourcePageVC.viewControllerPage(at: pageIndex, storyboard: storyboard) else { return }
        let viewControllers = [staringVC]
        self.pageVC.setViewControllers(viewControllers, direction: .forward, animated: true, completion: nil)
        
        self.addChild(self.pageVC)
        self.view.addSubview(self.pageVC.view)
        self.pageVC.didMove(toParent: self)
        
        self.view.gestureRecognizers = self.pageVC.gestureRecognizers
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        NotificationCenter.default.addObserver(self, selector: #selector(ScreeningPageVC.enterForeground), name: UIApplication.willEnterForegroundNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(ScreeningPageVC.enterBackground), name: UIApplication.didEnterBackgroundNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(ScreeningPageVC.willTerminate), name: UIApplication.willTerminateNotification, object: nil)

        installTimerInterrupts()
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)

        NotificationCenter.default.removeObserver(self)

        uninstallTimerInterrupts()
        stopStopWatch()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)

        // Stop if recording
        AudioRecorder2.instance.stop()

        // Stop talking
        TextToSpeech.sharedInstance.stopSpeaking()
    }
    
    var timer: Timer? = nil
    
    private func installTimerInterrupts() {
        if let info = ScreeningDataManager.instance.currentInfo() {

            if 0 < info.time_limit.intValue && info.time_limit.intValue < 999 {
                timer = Timer.scheduledTimer(
                    timeInterval: 1.0,
                    target:self,
                    selector:#selector(self.timerAction(sender:)),
                    userInfo:nil,
                    repeats:true)

                timer?.fire()
            }
        }
    }

    @objc private func timerAction(sender: Timer) {
        if let info = ScreeningDataManager.instance.currentInfo() {
            let duration = info.getDuration()
            let time_limit = info.time_limit.intValue * 60 // minutes

            if time_limit - duration < 0 {
                Auxiliary.showMessage(title: "Time is up!", body: "")
                sender.invalidate()
                timer?.invalidate()
                timer = nil
            }
        }
    }

    private func uninstallTimerInterrupts() {
        timer?.invalidate()
        timer = nil
    }




    func moveToTheLastPageViewed() {

        guard let currentInfo = ScreeningDataManager.instance.currentInfo() else { return }
        let last_read_question_id = currentInfo.last_read_question_id
        
        let questions = Database.instance.getQuestionTable()

        pageIndex = 0

        let x = questions.filter { $0.1.id == last_read_question_id.intValue }
        
        if let pageIndex = x.first?.0 {
            movePage(page: pageIndex)
        }
    }

    func updateLastIndex() {

        guard let currentInfo = ScreeningDataManager.instance.currentInfo() else { return }
        let questionTable = Database.instance.getQuestionTable()

        if let modelController = _customDataSourcePageVC {
            
            var pageIndex = modelController.pageIndex


            while 0 < pageIndex && questionTable[pageIndex] == nil {
                pageIndex -= 1
            }
            
            
            if let theQuestion = questionTable[pageIndex] {
                
                currentInfo.last_read_question_id = theQuestion.id as NSNumber
                
            } else {
                
                currentInfo.last_read_question_id = 0
                
                for index in 0..<questionTable.count {
                    //  When you find even one, it ends
                    if let question = questionTable[index] {
                        currentInfo.last_read_question_id = question.id as NSNumber
                        break
                    }
                }
            }
        }

        ScreeningDataManager.instance.save()
    }


    func movePage(page: Int) {
        pageIndex = page

        let storyboard: UIStoryboard = UIStoryboard(name: "PageView", bundle: nil)
        if let startingViewController = self.customDataSourcePageVC.viewControllerPage(at: page, storyboard: storyboard) {
            
            pageMoved(vc: startingViewController)

            // If you start it and have never seen Screening, it is not initialized and nil
            let viewControllers = [startingViewController]
            self.pageVC.setViewControllers(viewControllers, direction: .forward, animated: false, completion: { done in })
        }
    }

    func nextPage() {
        guard let currentViewController = pageVC.viewControllers![0] as? QuestionBaseVC else { return }
        let pageIndex = currentViewController.pageIndex
        movePage(page: pageIndex + 1)
    }






    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {

        if let vc = (pageVC.viewControllers![0]) as? QuestionBaseVC {
            pageMoved(vc: vc)
        }
    }



    // Commonly called when the page changes
    // Since it is also called by didFinishAnimating, there is no bug due to look-ahead (viewControllerAtIndex can be read even by look-ahead.

    func pageMoved(vc: QuestionBaseVC) {

        switch vc {
        case is CongratulationsVC:
            self.navigationItem.title = "Congratulations"
        default:
            // pageIndex 
            let questionTable = Database.instance.getQuestionTable()
            guard let lastPageIndex = Array(questionTable.keys).max() else { return }
            self.navigationItem.title = "Page Index = \(vc.pageIndex + 1)/\(lastPageIndex + 1), ID = \(vc.question.id)"
           
        }


        startStopWatch(question: vc.question)

        if AudioRecordingValue().value == true {
            toggleAutoRecording(vc: vc)
        }
    }
    
    @objc fileprivate func handleBackButton() {
        dismiss(animated: true, completion: nil)
    }

    // TIMER
    
    var lastOpennedCategory = ""
    var dateWhenCurrentCategoryIsOpen = Date()
    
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

    // MARK: - recording
    
    var lastOpennedCategoryID = -1
    
    func toggleAutoRecording(vc: QuestionBaseVC) {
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

    
    @objc func enterBackground() {
        let elapsed_time = Int(Date().timeIntervalSince(dateWhenCurrentCategoryIsOpen as Date))
        
        if !lastOpennedCategory.isEmpty {
            if let info = ScreeningDataManager.instance.currentInfo() {
                if info.elapsed_time_dic[lastOpennedCategory] == nil {
                    
                    info.elapsed_time_dic[lastOpennedCategory] = elapsed_time
                } else {
                   
                    info.elapsed_time_dic[lastOpennedCategory]! += elapsed_time
                }
            }
        }
    }


    @objc func willTerminate() {
        // resume stop watch
        uninstallTimerInterrupts()
        stopStopWatch()
        ScreeningDataManager.instance.save()
    }
}


 // MARK: - PageVC Delegate
extension ScreeningPageVC: UIPageViewControllerDelegate {
    
    func pageViewController(_ pageViewController: UIPageViewController, spineLocationFor orientation: UIInterfaceOrientation) -> UIPageViewController.SpineLocation {
        
        if (orientation == .portrait) || (orientation == .portraitUpsideDown) || (UIDevice.current.userInterfaceIdiom == .phone) {
            
            guard let currentVC = self.pageVC.viewControllers?[0] else { return .none }
            let viewControllers = [currentVC]
            self.pageVC.setViewControllers(viewControllers, direction: .forward, animated: true, completion: nil)
            
            self.pageVC.isDoubleSided = false
            return .mid
        }
        
        guard let currentVC = self.pageVC.viewControllers?[0] as? QuestionBaseVC else { return .none }
        
        var viewControllers: [UIViewController]
        
        let indexOfCurrentVC = self.customDataSourcePageVC.indexOFVC(currentVC)
        
        if (indexOfCurrentVC == 0 || indexOfCurrentVC % 2 == 0) {
            
            guard let nextVC = self.customDataSourcePageVC.pageViewController(self.pageVC, viewControllerBefore: currentVC) as? QuestionBaseVC else { return .none }
            
            viewControllers = [currentVC, nextVC]
        } else {
            guard let previousVC = self.customDataSourcePageVC.pageViewController(self.pageVC, viewControllerBefore: currentVC) as? QuestionBaseVC else { return .none }
            viewControllers = [previousVC, currentVC]
        }
        
        self.pageVC.setViewControllers(viewControllers, direction: .forward, animated: true, completion: nil)
        return .mid
    }
    
    
}

