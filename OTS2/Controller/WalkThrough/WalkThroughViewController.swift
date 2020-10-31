//
//  MasterViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/29/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class WalkThroughViewController: UIViewController, WalkThroughPageVCDelegate {
  
    // MARK: - properties
    var walkThroughPageVC: WalkThroughPageVC?
    
    
    // MARK: - Outlets
    
    @IBOutlet weak var next_BT: UIButton! {
        didSet {
            next_BT.layer.cornerRadius = 25.0
            next_BT.clipsToBounds = true
            next_BT.translatesAutoresizingMaskIntoConstraints = false
            next_BT.widthAnchor.constraint(equalToConstant: 150).isActive = true
            next_BT.heightAnchor.constraint(equalToConstant: 50).isActive = true
        }
    }
    
    @IBOutlet weak var skip_BT: UIButton! {
        didSet {
            skip_BT.layer.cornerRadius = 25.0
            skip_BT.clipsToBounds = true
            skip_BT.translatesAutoresizingMaskIntoConstraints = false
            skip_BT.widthAnchor.constraint(equalToConstant: 150).isActive = true
            skip_BT.heightAnchor.constraint(equalToConstant: 50).isActive = true
        }
    }
    
    @IBOutlet weak var page_ControlWlak: UIPageControl!
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    // MARK: - navigate
    // Recall that the container view connects with the Walkthrough Page View Controller through an embed segue 
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
        let destination = segue.destination
        if let pageVC = destination as? WalkThroughPageVC {
            walkThroughPageVC = pageVC
            pageVC.walkThroughPageDelegate = self
        }
    }
    // MARK: - Actions
    
    @IBAction func nextButton_Pressed(_ sender: Any) {
        
        if let index = walkThroughPageVC?.currentIndex {
            switch index {
            case 0...5:
                walkThroughPageVC?.forwardPage()
            case 5:
                dismiss(animated: true, completion: nil)
            default:
                break
            }
        }
        
        updateUI()
    }
    
    @IBAction func skipButton_Pressed(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }
    
   
    
    // MARK: - SetupUI
    func updateUI() {
        
        if let index = walkThroughPageVC?.currentIndex {
            switch index {
            case 0...5:
                next_BT.setTitle("Next", for: .normal)
                skip_BT.isHidden = false
            case 5:
                next_BT.setTitle("Finished", for: .normal)
                skip_BT.isHidden = true
            default:
                break
            }
            
            page_ControlWlak.currentPage = index
        }
    }
    
    func didUpdatePageIndex(currentIndex: Int) {
        updateUI()
    }
    
    
}
