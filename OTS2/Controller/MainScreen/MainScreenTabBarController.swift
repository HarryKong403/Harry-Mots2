//
//  MainScreenTabBarController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/25/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import SVProgressHUD

class MainScreenTabBarController: UITabBarController {
    
  
    

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        
        
        self.viewControllers = [
            generateNavController(vc: ProfileTableViewController(), title: "Profile", image: #imageLiteral(resourceName: "Profile"), selectedImage: #imageLiteral(resourceName: "Profile(unselected)")),
            generateNavController(vc: OverviewController(), title: "OverView", image: #imageLiteral(resourceName: "Overview"), selectedImage: #imageLiteral(resourceName: "Overview(unselected)")),
            generateNavController(vc: ScreeningPageViewController(), title: "Screening", image: #imageLiteral(resourceName: "Screening"), selectedImage: #imageLiteral(resourceName: "Screening(unselected)")),
            generateNavController(vc: AudioListTableViewController(), title: "AudioList", image: #imageLiteral(resourceName: "AudioList"), selectedImage: #imageLiteral(resourceName: "AudioList(unselected)")),
            generateNavController(vc: ResultTableViewController(), title: "Result", image: #imageLiteral(resourceName: "Result-1"), selectedImage: #imageLiteral(resourceName: "Result(unselected)"))
        ]
        
        
    }
    
    fileprivate func generateNavController(vc: UIViewController, title: String, image: UIImage, selectedImage: UIImage) -> UINavigationController {
        vc.navigationItem.title = title
        let navController = UINavigationController(rootViewController: vc)
        navController.tabBarItem.image = image.imageResize(sizeChange: .init(width: 55, height: 55)).withRenderingMode(.alwaysOriginal)
        navController.tabBarItem.imageInsets = UIEdgeInsets(top: 10, left: 0, bottom: 0, right: 0)
        navController.tabBarItem.selectedImage = selectedImage.imageResize(sizeChange: .init(width: 55, height: 55)).withRenderingMode(.alwaysOriginal)
        return navController
    }
    
}

extension UIImage {

    func imageResize (sizeChange:CGSize)-> UIImage{

        let hasAlpha = true
        let scale: CGFloat = 0.0 // Use scale factor of main screen

        UIGraphicsBeginImageContextWithOptions(sizeChange, !hasAlpha, scale)
        self.draw(in: CGRect(origin: CGPoint.zero, size: sizeChange))

        let scaledImage = UIGraphicsGetImageFromCurrentImageContext()
        return scaledImage!
    }

}
