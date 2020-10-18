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
           generateNavController(storyboardName: "Profile", vcName: "ProfileTableViewController", image: #imageLiteral(resourceName: "Profile"), selectedImage: #imageLiteral(resourceName: "Profile(unselected)")),
            generateNavController(storyboardName: "Overview", vcName: "OverviewController", image: #imageLiteral(resourceName: "Overview"), selectedImage: #imageLiteral(resourceName: "Overview(unselected)")),
            generateNavController(storyboardName: "Screening", vcName: "ScreeningPageVC", image: #imageLiteral(resourceName: "Screening"), selectedImage: #imageLiteral(resourceName: "Screening(unselected)")),
            generateNavController(storyboardName: "AudioList", vcName: "AudioListTableViewController", image: #imageLiteral(resourceName: "AudioList"), selectedImage: #imageLiteral(resourceName: "AudioList(unselected)")),
            generateNavController(storyboardName: "Result", vcName: "ResultViewController", image: #imageLiteral(resourceName: "Result"), selectedImage: #imageLiteral(resourceName: "Result(unselected)"))
        ]
        
      
        
    }
    
   
    
    fileprivate func generateNavController(storyboardName: String, vcName: String, image: UIImage, selectedImage: UIImage) -> UINavigationController  {

        let storyboard = UIStoryboard(name: storyboardName, bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: vcName)
        vc.navigationItem.title = storyboardName
        let navController = UINavigationController(rootViewController: vc)
        navController.tabBarItem.image = image.imageResize(sizeChange: .init(width: 55, height: 55)).withRenderingMode(.alwaysOriginal)
        navController.tabBarItem.imageInsets = UIEdgeInsets(top: 10, left: 0, bottom: 0, right: 0)
        navController.tabBarItem.selectedImage = selectedImage.imageResize(sizeChange: .init(width: 55, height: 55)).withRenderingMode(.alwaysOriginal)

        return navController
    }

    func load(id: String) {

        // Extract Question [] from ScreeningData, extract ID and put it in an array
        var selected_questions = [Int]()
        
        //Extract Screening Data from User Data
        if let screening_data = ScreeningDataManager.instance.load(id: id) {
            if let answers = screening_data.answers {
                for answer in answers {
                    if answer is Answer {
                        let a = answer as! Answer
                        selected_questions.append(a.id as! Int)
                    }
                }
            }
            
            selected_questions = selected_questions.sorted()
            
            // Put the array in Database and create a read method in Database
            Database.instance.load_questions_by_id(selectedQuestionIDs: selected_questions)
            
        }
    }
    
    // MARK: - @objc func
    @objc fileprivate func handleBackButton() {
        dismiss(animated: true, completion: nil)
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
    
    
    func load(id: String) {
        
        var selected_questions = [Int]()
        
        if let screening_data = ScreeningDataManager.instance.load(id: id) {
            if let answers = screening_data.answers {
                for answer in answers {
                    if answer is Answer {
                        let a = answer as! Answer
                        selected_questions.append(a.id as! Int)
                    }
                }
            }
            
            selected_questions = selected_questions.sorted()
            
            Database.instance.load_questions_by_id(selectedQuestionIDs: selected_questions)
            
        }
    }

}
