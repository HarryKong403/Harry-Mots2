//
//  GettingStartedPageVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/2/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit



class GettingStartedPageVC: UIPageViewController, UIPageViewControllerDataSource, UIPageViewControllerDelegate {

    
    // MARK: - properties
    var pageHeadings = [
        "To enter a new screening profile, tap the New button.",
        "This screen enables the clinician to quickly select Age Range, and later put in the exact birthday.",
        "You can choose time limits for screening from 10 minutes up to Unlimited.",
        "You can enable and disable categories of questions that you want to use.",
        "On the Recent Screening Data page the two icons in every row would be the Time Limit and the Age Range that you've selected."
    ]
    var pageImages = [
        "tutorial(new)",
        "tutorial(selectage)",
        "tutorial(selecttimelimit)",
        "tutorial(selectcategory)",
        "recent_screening_data"
    ]
   
    var pageSubHeadings = [
        "",
        "Selecting the 2-3 years button, will filter out questions that are typically above the age range.",
        "If you choose Unlimited, all the questions will be shown for that age range. By selecting  a time limit, the App will let you choose categories of questions that would be within the selected time frame.",
        "7 / 9 means that 6 out of 9 questions will be selected. If you desire criterion based screening then for consistency always select Unlimited. If you have selected Unlimited time frame, the Select Screening Categories page will not appear.",
        ""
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
        
        var index = (viewController as! GettingStartedContentVC).index
        index -= 1
        return contentViewController(at: index)
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        
        var index = (viewController as! GettingStartedContentVC).index
        index += 1
        return contentViewController(at: index)
    }
    
    func contentViewController(at index: Int) -> GettingStartedContentVC? {
        
        if index < 0 || index >= pageHeadings.count { return nil }
        
        // Create a new view controller and pass suitable data.
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let pageContentViewController = storyboard.instantiateViewController(withIdentifier: "GettingStartedContentVC") as? GettingStartedContentVC {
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
            if let contentViewController = pageViewController.viewControllers?.first as? GettingStartedContentVC {
                currentIndex = contentViewController.index
                walkThroughPageDelegate?.didUpdatePageIndex(currentIndex: contentViewController.index)
            }
        }
    }
    
}



