//
//  ScreeningViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/2/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class ScreeningPageVC: UIViewController {
    
    var pageIndex = 0
    
    lazy var viewControllerList: [UIViewController] = {
        let storyboard = UIStoryboard(name: "PageView", bundle: nil)
        
        let congratVC = storyboard.instantiateViewController(withIdentifier: "CongratulationsViewController") as! CongratulationsViewController
        let question3 = storyboard.instantiateViewController(withIdentifier: "Question3ViewController") as! Question3ViewController
        return [question3 ,congratVC]
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.dataSource = self
        
        
        
        if let firstViewController = viewControllerList.first {
            self.setViewControllers([firstViewController], direction: .forward, animated: true)
        }
    }
    
  
}

extension ScreeningPageVC: UIPageViewControllerDataSource {
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        
        guard let vcIndex = viewControllerList.firstIndex(of: viewController) else { return nil }
        let previuseIndex = vcIndex - 1
        guard previuseIndex >= 0 else { return nil }
        guard viewControllerList.count > previuseIndex else { return nil }
        
        return viewControllerList[previuseIndex]
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        
        guard let vcIndex = viewControllerList.firstIndex(of: viewController) else { return nil }
        let nextIndex = vcIndex + 1
        guard viewControllerList.count != nextIndex else { return nil }
        guard viewControllerList.count > nextIndex else { return nil }
        return viewControllerList[nextIndex]
    }
 

    
}
