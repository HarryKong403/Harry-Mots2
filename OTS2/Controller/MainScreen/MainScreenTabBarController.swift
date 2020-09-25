//
//  MainScreenTabBarController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/25/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class MainScreenTabBarController: UITabBarController {
    
  

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white
        // Do any additional setup after loading the view.
        viewControllers = [
            generateNavController(vc: UIViewController(), title: "Profile"),
            generateNavController(vc: UIViewController(), title: "OverView"),
            generateNavController(vc: UIViewController(), title: "Screening"),
            generateNavController(vc: UIViewController(), title: "AudioList"),
            generateNavController(vc: UIViewController(), title: "Result")
        ]
    }
   
    fileprivate func generateNavController(vc: UIViewController, title: String) -> UINavigationController {
        vc.navigationItem.title = title
        let navController = UINavigationController(rootViewController: vc)
        navController.title = title
        return navController
    }

}


