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
}
