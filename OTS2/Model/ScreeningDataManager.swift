//
//  ScreeningDataManager.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/21/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation
import UIKit
import CoreData

enum sortBy: String {
    case dates = "screening_date"
    case first_name = "student_name"
    case family_name = "family_name"
    case grade = "grade"
    case birthday = "date_of_birth"
}

final class ScreeningDataManager {
    let appDel: AppDelegate
    let context: NSManagedObjectContext
    let screeningRequest: NSFetchRequest<NSFetchRequestResult>
    @objc private dynamic var info: ScreeningData? = nil

    static let instance = ScreeningDataManager()

    private init() {
        appDel = UIApplication.shared.delegate as! AppDelegate
        context = appDel.managedObjectContext
        screeningRequest = NSFetchRequest(entityName: "ScreeningData")
        screeningRequest.returnsObjectsAsFaults = false
    }

    func new() -> ScreeningData? {
        let entity = NSEntityDescription.entity(forEntityName: "ScreeningData", in: context)
        info = ScreeningData(entity: entity!, insertInto: context)
        info?.initialize()
        save()
        return info
    }

    func save() {
        try! context.save()

//        if context.hasChanges {
//            try! context.save()
//        }
    }

    func load(id: String) -> ScreeningData? {
        
        info = getData().filter{ $0.id == id }.first
        if let time_limit = info?.time_limit
        {
            if !(0 <= Int(truncating: time_limit) && Int(truncating: time_limit) <= 999) {
//                print("不正なタイムリミットをunlimited（999分）に修正しました")
                info!.time_limit = 999
            }
        }
        
        return info
    }

    func deleteRecord(identifier: String) {
        for data in getData() {
            if data.id == identifier {
                context.delete(data)
                deleteAudio(data: data)
            }
        }

        save()
    }


    func deleteAudio(data: ScreeningData) {
        let manager = FileManager.default
        let documentsPath = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0]
        let directory_path = documentsPath.stringByAppendingPathComponent(path: data.id)

        if manager.fileExists(atPath: directory_path) {

            do {
                try manager.removeItem(atPath: directory_path)
            } catch {

            }
        }


    }

    func currentInfo() -> ScreeningData? {
        assert(info != nil, "Screening Infoがnilです")
        return info
    }

    var sortType: sortBy = sortBy.dates

    func getData() -> [ScreeningData] {
        let request = NSFetchRequest<NSFetchRequestResult>(entityName: "ScreeningData")
        request.returnsObjectsAsFaults = false
        let sortDescriptor = NSSortDescriptor(key: sortType.rawValue, ascending: false)
        request.sortDescriptors = [sortDescriptor]

        let data = (try? context.fetch(request)) as! [ScreeningData]?

        return data!
    }


    func clear() {
        info = nil
    }
    
    
}

