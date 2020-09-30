//
//  ScreeningPageViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/25/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class ScreeningPageViewController: UIViewController {
    
    fileprivate var myControllers = [UIViewController]()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        let redVC = UIViewController()
        redVC.view.backgroundColor = .systemRed
        let blueVC = UIViewController()
        blueVC.view.backgroundColor = .systemBlue
        let greenVC = UIViewController()
        greenVC.view.backgroundColor = .systemGreen
        myControllers.append(redVC)
        myControllers.append(blueVC)
        myControllers.append(greenVC)
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            self.presentPageVC()
        }
    }
    
    fileprivate func presentPageVC() {
        
        guard let firstVC = myControllers.first else { return }
        let pageVc = UIPageViewController(transitionStyle: .pageCurl,
                                          navigationOrientation: .horizontal,
                                          options: nil)
        pageVc.delegate = self
        pageVc.dataSource = self
        pageVc.setViewControllers([firstVC],
                                  direction: .forward,
                                  animated: true,
                                  completion: nil)
        
        self.addChild(pageVc)
        self.view.addSubview(pageVc.view)

        pageVc.didMove(toParent: self)

        // Add the page view controller's gesture recognizers to the book view controller's view so that the gestures are started more easily.
        self.view.gestureRecognizers = pageVc.gestureRecognizers
    }

}

extension ScreeningPageViewController: UIPageViewControllerDelegate, UIPageViewControllerDataSource {
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        
        guard let index = myControllers.firstIndex(of: viewController), index > 0 else {
            return nil
        }
        
        let before = index - 1
        
        return myControllers[before]
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        
        guard let index = myControllers.firstIndex(of: viewController), index < (myControllers.count - 1) else {
            return nil
        }
        
        let after = index + 1
        
        return myControllers[after]
    }
    
    
}
