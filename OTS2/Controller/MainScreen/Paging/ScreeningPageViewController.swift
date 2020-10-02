//
//  ScreeningPageViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/25/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class ScreeningPageViewController: UIViewController, UIPageViewControllerDelegate {

    let pageViewController = UIPageViewController(transitionStyle: .scroll, navigationOrientation: .horizontal, options: nil)
    var pageIndex = 0

    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
        // Configure the page view controller and add it as a child view controller.
        self.pageViewController.delegate = self
        self.pageViewController.dataSource = self.modelController

        let storyboard: UIStoryboard = UIStoryboard(name: "PageView", bundle: nil)
        guard let startingViewController = self.modelController.viewControllerAtIndex(index: pageIndex, storyboard: storyboard) else { return }
        let viewControllers = [startingViewController]
        self.pageViewController.setViewControllers(viewControllers, direction: .forward, animated: false, completion: {done in })


        self.addChild(self.pageViewController)
        self.view.addSubview(self.pageViewController.view)

        self.pageViewController.didMove(toParent: self)

        // Add the page view controller's gesture recognizers to the book view controller's view so that the gestures are started more easily.
        self.view.gestureRecognizers = self.pageViewController.gestureRecognizers

    }


  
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

    // MARK: - UIPageViewController delegate methods

    func pageViewController(_ pageViewController: UIPageViewController, spineLocationFor orientation: UIInterfaceOrientation) -> UIPageViewController.SpineLocation {
        if (orientation == .portrait) || (orientation == .portraitUpsideDown) || (UIDevice.current.userInterfaceIdiom == .phone) {
            // In portrait orientation or on iPhone: Set the spine position to "min" and the page view controller's view controllers array to contain just one view controller. Setting the spine position to 'UIPageViewControllerSpineLocationMid' in landscape orientation sets the doubleSided property to true, so set it to false here.
            let currentViewController = self.pageViewController.viewControllers![0]
            let viewControllers = [currentViewController]
            self.pageViewController.setViewControllers(viewControllers, direction: .forward, animated: true, completion: {done in })

            self.pageViewController.isDoubleSided = false
            return .min
        }

        // In landscape orientation: Set set the spine location to "mid" and the page view controller's view controllers array to contain two view controllers. If the current page is even, set it to contain the current and next view controllers; if it is odd, set the array to contain the previous and current view controllers.
        let currentViewController = self.pageViewController.viewControllers![0] as! BaseQuestionViewController
        var viewControllers: [UIViewController]

        let indexOfCurrentViewController = self.modelController.indexOfViewController(viewController: currentViewController)
        if (indexOfCurrentViewController == 0) || (indexOfCurrentViewController % 2 == 0) {
            
            let nextViewController = self.modelController.pageViewController(self.pageViewController, viewControllerAfter: currentViewController)
            
            viewControllers = [currentViewController, nextViewController!]

        } else {
            let previousViewController = self.modelController.pageViewController(self.pageViewController, viewControllerBefore: currentViewController)
            viewControllers = [previousViewController!, currentViewController]
        }
        self.pageViewController.setViewControllers(viewControllers, direction: .forward, animated: true, completion: {done in })

        return .mid
    }




    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        NotificationCenter.default.addObserver(self, selector: #selector(ScreeningPageViewController.enterForeground), name: UIApplication.willEnterForegroundNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(ScreeningPageViewController.enterBackground), name: UIApplication.didEnterBackgroundNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(ScreeningPageViewController.willTerminate), name: UIApplication.willTerminateNotification, object: nil)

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

            if 0 < Int(truncating: info.time_limit) && Int(truncating: info.time_limit) < 999 {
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
            let time_limit = Int(truncating: info.time_limit) * 60 // minutes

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

        let last_read_question_id = Int(truncating: ScreeningDataManager.instance.currentInfo()!.last_read_question_id)
        let questions = Database.instance.getQuestionTable()

        pageIndex = 0

        let x = questions.filter {$0.1.id == last_read_question_id}
        if let pageIndex = x.first?.0 {
            movePage(page: pageIndex)
        }
    }

    func updateLastIndex() {

        let questionTable = Database.instance.getQuestionTable()

        if let modelController = _modelController {
            var pageIndex = modelController.pageIndex

            // 通常予告ページは1ページ限り
            // もしquestionTable[pageIndex] == nil
            // すなわち予告ページなら1ページ戻るのを繰り返す ; if it is a preliminary announcement page, it repeats returning to 1 page
            // indexがマイナスになったら脱出しておく（ないはず）

            while 0 < pageIndex && questionTable[pageIndex] == nil {
                pageIndex -= 1
            }

            // pageIndexが負になるか問題ページを見つけているはず
            if let theQuestion = questionTable[pageIndex] {
                // theQuestionが存在する -> 問題ページを見つけた
                ScreeningDataManager.instance.currentInfo()!.last_read_question_id = theQuestion.id as NSNumber
            } else {
                // theQuestion == nil -> それでもnilの場合は何かのミス
                // 最初のquestionIDを設定しておく

                // 念のために0でも入れておく（存在しない）; I also put it as 0 for justification (does not exist)
                ScreeningDataManager.instance.currentInfo()!.last_read_question_id = 0

                for index in 0..<questionTable.count {
                    // 1つでも見つけたら終わり ; When you find even one, it ends
                    if let question = questionTable[index] {
                        ScreeningDataManager.instance.currentInfo()!.last_read_question_id = question.id as NSNumber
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
        if let startingViewController = self.modelController.viewControllerAtIndex(index: page, storyboard: storyboard) {
            pageMoved(vc: startingViewController)

            // 起動して一度もScreeningを見ていない場合は初期化されていないからnil
            let viewControllers = [startingViewController]
            self.pageViewController.setViewControllers(viewControllers, direction: .forward, animated: false, completion: { done in })
        }
    }

    func nextPage() {
        let currentViewController = pageViewController.viewControllers![0] as! BaseQuestionViewController
        let pageIndex = currentViewController.pageIndex
        movePage(page: pageIndex + 1)
    }






    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {

        if let vc = (pageViewController.viewControllers![0]) as? BaseQuestionViewController {
            pageMoved(vc: vc)
        }
    }



    // ページが遷移したときに共通して呼ばれる
    // didFinishAnimatingからも呼ばれるため先読みによるバグが起きない（viewControllerAtIndexは先読みでも読まれるからだめ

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
    
 
    
    var lastOpennedCategoryID = -1
    
    func toggleAutoRecording(vc: BaseQuestionViewController) {
        // auto recoridng
        if vc.question.auto_recording == "yes" {
            
            //TODO: これらの機能はAudioRecorder2に押し込みたい
            
            let recorder = AudioRecorder2.instance
            
            if recorder.recording == true {
                // 録音する必要のあるページで録音中
                
                // カテゴリIDが変化した場合、一度中断して新しく録音開始
                if lastOpennedCategoryID != vc.question.category_id {
                    recorder.stop()
                    
                    lastOpennedCategoryID = vc.question.category_id
                    recorder.record(category_name: vc.question.category_name)
                }
                
            } else {
                // 録音する必要のあるページで録音していなければ録音開始
                
                // 録音開始するカテゴリIDを保存
                lastOpennedCategoryID = vc.question.category_id
                recorder.record(category_name: vc.question.category_name)
            }
            
        } else {
            
            
            let recorder = AudioRecorder2.instance
            if recorder.recording == true {
                // 録音する必要のないページで録音中なら停止する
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
        // 今までのタイマーを止めて新しくタイマーを始める
        let elapsed_time = Int(Date().timeIntervalSince(dateWhenCurrentCategoryIsOpen as Date))
        
        if !lastOpennedCategory.isEmpty {
            if let info = ScreeningDataManager.instance.currentInfo() {
                if info.elapsed_time_dic[lastOpennedCategory] == nil {
                    // nil, 初めて登録する
                    info.elapsed_time_dic[lastOpennedCategory] = elapsed_time
                } else {
                    // 登録済み、今までの時間を足す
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
