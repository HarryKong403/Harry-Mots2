//
//  WalkThroughPageVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/29/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

protocol WalkThroughPageVCDelegate: class {
    func didUpdatePageIndex(currentIndex: Int)
}

class WalkThroughPageVC: UIPageViewController, UIPageViewControllerDataSource, UIPageViewControllerDelegate {
    
    // MARK: - properties
    var pageHeadings = [
        "Thank you for downloading this App.", "There are three buttons on the title page. The left one is the Settings button.",
        "To get information about out App, please press the right button.",
        "Press the middle button to start screening in the App."]
    var pageImages = [
        "tutorial_1",
        "tutorial(settingIcon)",
        "tutorial(getinfo)",
        "tutorial(startSLPS)"
    ]
    var pageSubHeadings = [
        "Please swipe to continue the tutorial slide show.",
        "The Setting view will be shown.",
        "The Info view will be shown.",
        "It is the main function of this application."
    ]
    
    var currentIndex = 0
    weak var walkThroughPageDelegate: WalkThroughPageVCDelegate?
    

    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Set the data source to itself
        dataSource = self
        delegate = self
        
        // Create the first walkthrough screen
        if let startingViewController = contentViewController(at: 0) {
            setViewControllers([startingViewController], direction: .forward, animated: true, completion: nil)
        }
    }
    
    
    
    // MARK: - Page Datasource
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        
        var index = (viewController as! WalkThroughContentVC).index
        index -= 1
        return contentViewController(at: index)
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        
        var index = (viewController as! WalkThroughContentVC).index
        index += 1
        return contentViewController(at: index)
    }
    
    func contentViewController(at index: Int) -> WalkThroughContentVC? {
        
        if index < 0 || index >= pageHeadings.count { return nil }
        
        // Create a new view controller and pass suitable data.
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let pageContentViewController = storyboard.instantiateViewController(withIdentifier: "WalkThroughContentVC") as? WalkThroughContentVC {
            pageContentViewController.image_TutorialName = pageImages[index]
            pageContentViewController.title_Label = pageHeadings[index]
            pageContentViewController.desc_Label = pageSubHeadings[index]
            pageContentViewController.index = index
            return pageContentViewController
        }
        return nil
        
    }
    
    // MARK: - ForwardPage()
    func forwardPage() {
        currentIndex += 1
        if let nextVC = contentViewController(at: currentIndex) {
            setViewControllers([nextVC], direction: .forward, animated: true, completion: nil)
        }
    }
    
    // MARK: - PageControlerDelegate
    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {
        
        if completed {
            if let contentViewController = pageViewController.viewControllers?.first as? WalkThroughContentVC {
                currentIndex = contentViewController.index
                walkThroughPageDelegate?.didUpdatePageIndex(currentIndex: contentViewController.index)
            }
        }
    }
    
}

class PrefaceWalkThroughVC: WalkThroughPageVC {
    
    override var pageHeadings: [String] {
        didSet {
            pageHeadings = [
                "Thank you for downloading this App.", "There are three buttons on the title page. The left one is the Settings button.",
                "To get information about out App, please press the right button.",
                "Press the middle button to start screening in the App."]
        }
    }
    
    override var pageSubHeadings: [String] {
        didSet {
            pageSubHeadings = [
                "Please swipe to continue the tutorial slide show.",
                "The Setting view will be shown.",
                "The Info view will be shown.",
                "It is the main function of this application."
            ]
        }
    }
    
    override var pageImages: [String] {
        didSet {
            pageImages = [
                "tutorial_1",
                "tutorial(settingIcon)",
                "tutorial(getinfo)",
                "tutorial(startSLPS)"
            ]
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
}
