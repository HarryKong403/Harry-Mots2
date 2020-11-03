//
//  ResultPageVC.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/2/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit



class ResultPageVC: UIPageViewController, UIPageViewControllerDataSource, UIPageViewControllerDelegate {

    
    // MARK: - properties
    var pageHeadings = [
        "In the Result Screen,",
        "For security reasons, Google only allows images which are coming from trusted source.",
        "This is the Screening Main Screen.",
        "There are five buttons on the lower part of the page.",
        "The second button shows the Overview Page.",
        "If you go to other parts of the Screening App, the third button takes you back to where you left off within the Screening.",
        "The fourth button shows the Audio page that lists all recorded audio files.",
        "The fifth button shows the Result screen."
    ]
    var pageImages = [
        "tutorial(screeningMain)",
        "tutorial(profile)",
        "tutorial(overview)",
        "tutorial(screening)",
        "tutorial(audio)",
        "tutorial(result)",
        "",
        ""
    ]
   
    var pageSubHeadings = [
        "The first button is the Profile button which shows the Profile Page.",
        "The Overview Page enables you to jump to any category",
        "",
        "",
        "You can move to the Result screen any time you want.",
        "The Info view will be shown.",
        "It is the main function of this application.",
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
        
        var index = (viewController as! ResultContentVC).index
        index -= 1
        return contentViewController(at: index)
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        
        var index = (viewController as! ResultContentVC).index
        index += 1
        return contentViewController(at: index)
    }
    
    func contentViewController(at index: Int) -> ResultContentVC? {
        
        if index < 0 || index >= pageHeadings.count { return nil }
        
        // Create a new view controller and pass suitable data.
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let pageContentViewController = storyboard.instantiateViewController(withIdentifier: "ResultContentVC") as? ResultContentVC {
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
            if let contentViewController = pageViewController.viewControllers?.first as? ResultContentVC {
                currentIndex = contentViewController.index
                walkThroughPageDelegate?.didUpdatePageIndex(currentIndex: contentViewController.index)
            }
        }
    }
    
}



