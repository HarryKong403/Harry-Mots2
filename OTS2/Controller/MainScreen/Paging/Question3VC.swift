//
//  Question3ViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/2/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question3VC: QuestionBaseVC {

    // MARK: - Outlets
    @IBOutlet var tableView3: UITableView!
    @IBOutlet var imageView3: UIImageView!
    
    @IBOutlet weak var tableHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var imageLeftConstraint: NSLayoutConstraint!
    @IBOutlet weak var imageTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var tableTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var tableRightConstraint: NSLayoutConstraint!
    
    // MARK: - Properties
    var dataSource = TableViewDataSource()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        tableView3.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        tableView3.isScrollEnabled = false
        
        self.view.sendSubviewToBack(tableView3)
        self.view.bringSubviewToFront(imageView3)
        
        dataSource.question = question
        self.tableView3.dataSource = dataSource
        self.tableView3.delegate = dataSource
        
        if UIDevice.current.orientation.isLandscape
        {
            let screenSize = UIScreen.main.bounds.height
            imageLeftConstraint.constant = (UIScreen.main.bounds.width * 0.65)
            imageTopConstraint.constant = (screenSize * 0.27)
            tableTopConstraint.constant = (screenSize * 0.30)
            tableRightConstraint.constant = (screenSize  * 0.4)
        }
        
        NotificationCenter.default.addObserver(self, selector: #selector(deviceOrientationDidChange), name: UIDevice.orientationDidChangeNotification, object: nil) //links orientation changes to deviceOrientationDidChange function
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setImage_(imageView: imageView3)

        let rowHeight = 44
        let num_of_questions = question.buttons.count
        
        tableHeightConstraint.constant = CGFloat(rowHeight * num_of_questions)
    }
    
    @objc func deviceOrientationDidChange() {
        let screenSize = UIScreen.main.bounds.height
        let screenWidth = UIScreen.main.bounds.width
        if UIDevice.current.orientation.isLandscape
        {
            imageLeftConstraint.constant = (screenWidth * 0.65)
            imageTopConstraint.constant = (screenSize * 0.27)
            tableTopConstraint.constant = (screenSize * 0.30)
            tableRightConstraint.constant = (screenSize  * 0.4)
        }
        else//portrait
        {
            imageLeftConstraint.constant = (screenWidth * 0.27)
            imageTopConstraint.constant = (screenSize * 0.15)
            tableTopConstraint.constant = (screenSize * 0.50)
            tableRightConstraint.constant = 0
        }
    }
 
}
