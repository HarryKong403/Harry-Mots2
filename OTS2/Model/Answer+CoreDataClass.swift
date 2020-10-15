//
//  Answer+CoreDataClass.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/18/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//
//

import Foundation
import CoreData
import UIKit


public class Answer: NSManagedObject {
    
    static func create() -> Answer?
    {
        let appDel = UIApplication.shared.delegate as! AppDelegate
        let context = appDel.managedObjectContext
        let screeningRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "Answer")
        screeningRequest.returnsObjectsAsFaults = false
        
        guard let entity = NSEntityDescription.entity(forEntityName: "Answer", in: context) else { return .none }
        let answer = Answer(entity: entity, insertInto: context)
        
        answer.id = 0
        answer.memo = ""
        answer.result = "unanswered"
        answer.button = [Int]() 
        
        return answer
    }

}
