//
//  Answer+CoreDataClass.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/15/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//
//

import UIKit
import CoreData


public class Answer: NSManagedObject {
    
    static func create() -> Answer {
        
           let appDelegate = UIApplication.shared.delegate as! AppDelegate
            
            let answer = Answer(context: appDelegate.persistentContainer.viewContext)
            
            answer.id = 0
            answer.memo = ""
            answer.result = "unanswered"
            answer.button = [Int]()
            
            return answer
       
    }
    

}
