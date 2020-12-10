//
//  ScreenDataManager.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/16/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import CoreData
import Foundation
import SwiftUI

enum sortBy: String {
    case dates = "screening_date"
    case first_name = "student_name"
    case family_name = "family_name"
    case grade = "grade"
    case birthday = "date_of_birth"
}

class ScreeningDataManager {
    
    static let instance = ScreeningDataManager()
    let appDelegate = UIApplication.shared.delegate as! AppDelegate
    var fetchResultController: NSFetchedResultsController<ScreeningData>!
    var info: ScreeningData?
    
    func new() -> ScreeningData? {
        
        let screeningData = ScreeningData(context: appDelegate.persistentContainer.viewContext)
        
        let uuid = CFUUIDCreate(nil)
        screeningData.id = CFUUIDCreateString(nil, uuid) as String
        screeningData.screening_date = Date()
        screeningData.date_of_birth = Date()
        screeningData.vision_test_date = Date()
        screeningData.hearing_test_date = Date()
        screeningData.last_read_question_id = 0
        
        screeningData.student_name = "Avisa" // is a student's first name
        screeningData.family_name = "Poshtkouhi"
        screeningData.specialist_name = "Albin"
        screeningData.teachers_name = "Marlon"
        screeningData.grade = "80"
        screeningData.room = "room 405"
        screeningData.comprehension = -1
        screeningData.problem_solving = -1
        screeningData.intelligibility = -1
        
        screeningData.hearing_result = "Passed"
        screeningData.vision_result = "Passed"
        screeningData.gender = "Male"
        
        screeningData.time_limit = 999
        screeningData.target_age = 0
        
        screeningData.grammatical_question_excluded = false
        screeningData.articulation_question_excluded = false
        screeningData.articulation_question_only = false
        
        screeningData.elapsed_time_dic = Dictionary<String, Int>()
        
        screeningData.ethnicity = ""
        screeningData.native_language = ""
        
        screeningData.num_of_prompt_shown = Dictionary<Int, Int>()
        
        screeningData.accuracy_for_category = Dictionary<Int, Double>()
        
        screeningData.removed_categories_ID = Set<Int>()
        
        return screeningData
    }
    
    func save() {
        appDelegate.saveContext()
    }
    
    func getData() -> [ScreeningData] {
        var screeningDatas = [ScreeningData]()
        let fetchRequest: NSFetchRequest<ScreeningData> = ScreeningData.fetchRequest()
        let sortDescriptor = NSSortDescriptor(key: "student_name", ascending: true)
        fetchRequest.sortDescriptors = [sortDescriptor]
        let context = appDelegate.persistentContainer.viewContext
        fetchResultController = NSFetchedResultsController(fetchRequest: fetchRequest, managedObjectContext: context, sectionNameKeyPath: nil, cacheName: nil)
//        fetchResultController.delegate = self

        do {
        try fetchResultController.performFetch()
        if let fetchedObjects = fetchResultController.fetchedObjects {
            
        screeningDatas = fetchedObjects
            
        }
            } catch {
                print(error)
        }
        return screeningDatas
    }
    
    var sortType: sortBy = sortBy.dates
    
    func deleteAudio(data: ScreeningData) {
        let manager = FileManager.default
        let documentsPath = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0]
        guard let id = info?.id else {
            return
        }
        let directory_path = documentsPath.stringByAppendingPathComponent(path: id)

        if manager.fileExists(atPath: directory_path) {

            do {
                try manager.removeItem(atPath: directory_path)
            } catch let removeError {
                print("ScreeningDataManager---removeError", removeError)
            }
        }


    }
    
    func load(id: String) -> ScreeningData? {
        
        info = getData().filter{ $0.id == id }.first!
        
        if let time_limit = info?.time_limit
        {
            if !(0 <= time_limit && time_limit <= 999) {
                info?.time_limit = 999
            }
        }
        
        return info
    }
    
    func deleteRecord(identifier: String) {
        for data in getData() {
            if data.id == identifier {
                appDelegate.delete(data)
                deleteAudio(data: data)
            }
        }

        save()
    }
    
    func currentInfo() -> ScreeningData? {
        
        assert(info != nil, "Screening Info")
        return info
    }
    
    func clear() {
        info = nil
    }
    
}

