//
//  Answer+CoreDataClass.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/19/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//
//

import UIKit
import CoreData


public class Answer: NSManagedObject {

    // Insert code here to add functionality to your managed object subclass
        
        static func create() -> Answer
        {
            let appDel = UIApplication.shared.delegate as! AppDelegate
            let context = appDel.managedObjectContext
            let screeningRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "Answer")
            screeningRequest.returnsObjectsAsFaults = false

            let entity = NSEntityDescription.entity(forEntityName: "Answer", in: context)
            let answer = Answer(entity: entity!, insertInto: context)

            answer.id = 0
            answer.memo = ""
            answer.result = "unanswered"
            answer.button = [Int]()
            
            return answer
        }
        
}
