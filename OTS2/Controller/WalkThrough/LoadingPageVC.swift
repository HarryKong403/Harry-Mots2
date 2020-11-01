//
//  LoadingPageVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/1/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class LoadingPageVC: UIPageViewController, UIPageViewControllerDataSource, UIPageViewControllerDelegate {
    
    
    // MARK: - properties
    var pageHeadings = [
        "First, you will see is the Recent Screeening Data View.",
        "Here is a summary of a student's profile.",
        "The highlighted area is an icon that shows the time limit.",
        "The highlighted area is an icon that shows the child's age range."
    ]
    var pageImages = [
        "recent_screening_data",
        "student_profile_summary",
        "tutorial(timelimit)",
        "tutorial(age)"
    ]
    var pageSubHeadings = [
        "These are the screening data that you have created.",
        "Here is the highlighted area shows the summary of a student profile.",
        "We'll explain later what is meant by the time limit.",
        "We'll explain later what is meant by the age range."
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
        
        var index = (viewController as! LoadingWalkContentVC).index
        index -= 1
        return contentViewController(at: index)
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        
        var index = (viewController as! LoadingWalkContentVC).index
        index += 1
        return contentViewController(at: index)
    }
    
    func contentViewController(at index: Int) -> LoadingWalkContentVC? {
        
        if index < 0 || index >= pageHeadings.count { return nil }
        
        // Create a new view controller and pass suitable data.
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let pageContentViewController = storyboard.instantiateViewController(withIdentifier: "LoadingWalkContentVC") as? LoadingWalkContentVC {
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
            if let contentViewController = pageViewController.viewControllers?.first as? LoadingWalkContentVC {
                currentIndex = contentViewController.index
                walkThroughPageDelegate?.didUpdatePageIndex(currentIndex: contentViewController.index)
            }
        }
    }
    
}
