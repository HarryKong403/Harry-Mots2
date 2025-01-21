//
//  configureReportWithTestsApp.swift
//  configureReportWithTests
//
//

import SwiftUI
import CoreData

class DataController: ObservableObject {
    let container = NSPersistentContainer(name: "DataModel")
    
    init() {
        container.loadPersistentStores { description, error in
            if let error = error {
                print("Core Data failed to load with error \(error.localizedDescription)")
            }
        }
    }
}



@main
struct configureReportWithTestsApp: App {
    @StateObject private var dataController = DataController()
    @StateObject var session:SessionViewModel = SessionViewModel()

    
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(session)
                .environment(\.managedObjectContext, dataController.container.viewContext)
        }
    }
}
