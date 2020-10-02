//
//  Question3ViewController.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/2/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit

class Question3ViewController: BaseQuestionViewController
{
    @IBOutlet weak var image: UIImageView!
    @IBOutlet weak var table: UITableView!
   
    @IBOutlet weak var tableHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var imageLeftConstraint: NSLayoutConstraint!
    @IBOutlet weak var imageTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var tableTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var tableRightConstraint: NSLayoutConstraint!
    
    
    var datasource = TableViewDataSource()


    @objc func deviceOrientationDidChange(){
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
    
    override func viewDidLoad()
    {
        super.viewDidLoad()
        table.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        table.isScrollEnabled = false
        
        self.view.sendSubviewToBack(table)
        self.view.bringSubviewToFront(image)
        datasource.question = question
        self.table.delegate = datasource
        self.table.dataSource = datasource
        
        
        
        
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

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }
    
    override func viewWillAppear(_ animated: Bool)
    {
        super.viewWillAppear(animated)
        setImage_(imageView: image)

        let rowHeight = 44
        let num_of_questions = question.buttons.count
        
        tableHeightConstraint.constant = CGFloat(rowHeight * num_of_questions)
    }
}



class QuestionType4DataSource: TableViewDataSource
{
    
}
