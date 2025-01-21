//
//  SessionViewModel.swift
//  configureReport
//
//

import Foundation
import SwiftUI
import Combine
import CoreData

class SessionViewModel: ObservableObject {
    @Published var totalScoreIsChecked = true
    @Published var strengthIsChecked = false
    @Published var unansweredQuestionsIsChecked = true
    @Published var barChartIsChecked = false
    @Published var scatterChartIsChecked = false
    @Published var pieChartIsChecked = true
    @Published var radarChartIsChecked = true
    @Published var averageMeanIsChecked = true
    @Published var medianIsChecked = true
    @Published var stdDeviationIsChecked = true
    @Published var allCategoriesIsChecked = true
    @Published var topCategorySkippedIsChecked = true
    @Published var weakestChartIsChecked = true
    
    
    func initWithCoreData(sessionID: UUID){
        print("Init with Core Data")
    }
    func updateWithCoreData(sessionID: UUID){
        print("Update with Core Data")
    }
    
    func getSessionIDsWithDate(date: Date) -> [UUID]?{
        
        //Be careful not to create Core Data relationships from instances in one persistent store to instances of another peristent store.
        //If you need to create a realtionship between entities in different stores, e.g. SQLite & SQLite + Binary, you typically use fetched properties.
        let mobjcon = DataController().container.newBackgroundContext()

        var IDs: [UUID] = []
        
        //Use a NSPredicate to search the database for sessions between the start of the day and the end of the day
        let startDay = Calendar.current.startOfDay(for: date)
        let endDay = Calendar.current.date(bySettingHour: 23, minute: 59, second: 59, of: startDay)
        
        do {
            let fetchRequest: NSFetchRequest<Session> = Session.fetchRequest()
            let sortDescriptors = NSSortDescriptor(key: "session_date", ascending: true)
            
            let predicate = NSPredicate(format: "session_date >= %@ && session_date < %@", startDay as NSDate, endDay! as NSDate)

            fetchRequest.predicate = predicate
            fetchRequest.sortDescriptors = [sortDescriptors]

            let sessions = try mobjcon.fetch(fetchRequest)
            
            if sessions.isEmpty == true {
                print("Did not find any sessions.")
            }
            
            for session in sessions {
                IDs.append(session.session_ID!)
            }
            
        } catch {
            print("Error fetching")
        }
        
        if IDs.isEmpty == false {
            return IDs
        } else {
            return nil
        }
        
    }
    
    func getSessionIDsWithFetchedProperties(date: Date) -> [UUID]? {
        
        let mobjcon = DataController().container.newBackgroundContext()

        var IDs: [UUID] = []
        
        let startDay = Calendar.current.startOfDay(for: date)
        let endDay = Calendar.current.date(bySettingHour: 23, minute: 59, second: 59, of: startDay)
        
        let tmpSession = Session(context: mobjcon)
        tmpSession.fetch_start_day = startDay
        tmpSession.fetch_end_day = endDay
        let sessions = tmpSession.sessions_on_date
        
        //clean up tmp session
        mobjcon.delete(tmpSession)
        
        if sessions!.isEmpty == true {
            print("Did not find any sessions.")
        }
        
        for session in sessions! {
            IDs.append(session.session_ID!)
        }
        
        if IDs.isEmpty == false {
            return IDs
        } else {
            return nil
        }
    
    }
    
}

struct ChartAndGraphModel: Identifiable {
    let id = UUID()
    let category: String
    let categoryPercentage: Int
    let color: Color
    
}


extension Session {
    var sessions_on_date: [Session]? { // the accessor of the sessions_on_date property
        return value(forKey: "sessions_on_date") as? [Session]
    }
}
