//
//  AppDelegate.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/10/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import CoreData
import Firebase


@UIApplicationMain
    class AppDelegate: UIResponder, UIApplicationDelegate {



    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        FirebaseApp.configure()
        
        return true
    }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
      
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
       
    }

        // MARK: - Core Data stack

        lazy var persistentContainer: NSPersistentContainer = {
            
            let container = NSPersistentContainer(name: "OTS2")
            container.loadPersistentStores(completionHandler: { (storeDescription, error) in
                if let error = error as NSError? {
                    fatalError("Unresolved error \(error), \(error.userInfo)")
                }
            })
            return container
        }()

        // MARK: - Core Data Saving support

        func saveContext () {
            let context = persistentContainer.viewContext
            if context.hasChanges {
                do {
                    try context.save()
                } catch {
                    let nserror = error as NSError
                    fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
                }
            }
        }

    }

/*
func parseCSVFile() {
 
    let dataString = openCSVFile("slps2", oftype: "csv")
    var items: [(category_id:String, tts_id:String, id:String, age:String, category_name:String, short_category_name:String, instruction:String, prompt:String, is_grammatical:String, is_articulation:String, question:String, tts1:String, tts2:String, image:String, question_type:String, max_selection:String, duration:String, dependency:String, auto_recording:String, button1:String, button_description1:String, button2:String, button_description2:String, button3:String, button_description3:String, button4:String, button_description4:String, button5:String, button_description5:String, button6:String, button_description6:String, button7:String, button_description7:String, button8:String, button_description8:String, button9:String, button_description9:String, button10:String, button_description10:String, button11:String, button_description11:String, button12:String, button_description12:String, button13:String, button_description13:String, button14:String, button_description14:String, button15:String, button_description15: String)] = []
    let lines: [String] = (dataString?.components(separatedBy: .newlines))!
    for line in lines {
        var values: [String] = []
        if line != "" {
            if line.range(of: "\"") != nil {
                var textToScan: String = line
                var value: String?
                var textScanner: Scanner = Scanner(string: textToScan)
                while !textScanner.isAtEnd {
                    if (textScanner.string as NSString).substring(to: 1) == "\"" {
                        textScanner.currentIndex = textScanner.string.index(after: textScanner.currentIndex)
                        value = textScanner.scanUpToString("\"")
                        textScanner.currentIndex = textScanner.string.index(after: textScanner.currentIndex)
                    } else {
                        value = textScanner.scanUpToString(",")
                    }
                    
                    if let value = value {
                        values.append(value as String)
                    }
                    
                    if !textScanner.isAtEnd {
                        let indexPlusOne = textScanner.string.index(after: textScanner.currentIndex)
                        textToScan = String(textScanner.string[indexPlusOne...])
                    } else {
                        textToScan = ""
                    }
                    textScanner = Scanner(string: textToScan)
                }
            } else {
                values = line.components(separatedBy: ",")
            }
            
            let item = (values[0], values[1], values[2], values[3], values[4], values[5], values[6], values[7], values[8], values[9], values[10], values[11], values[12], values[13], values[14], values[15], values[16], values[17], values[18], values[19], values[20], values[21], values[22], values[23], values[24], values[25], values[26], values[27], values[28], values[29], values[30], values[31], values[32], values[33], values[34], values[35], values[36], values[37], values[38], values[39], values[40], values[41], values[42], values[43], values[44], values[45], values[46], values[47], values[48])
            items.append(item)
        }
    }
    
    removeData()
    let context = persistentContainer.viewContext
    for item in items {
    let question = Question(context: context)
        question.id = item.id
        question.category_id = item.category_id
        question.tts_id = item.tts_id
        question.age = item.age
        question.category_name = item.category_name
        question.short_category_name = item.short_category_name
        question.instruction = item.instruction
        question.prompt = item.prompt
        question.is_grammatical = item.is_grammatical
        question.is_articulation = item.is_articulation
        question.question = item.question
        question.tts1 = item.tts1
        question.tts2 = item.tts2
        question.image = item.image
        question.question_type = item.question_type
        question.max_selection = item.max_selection
        question.duration = item.duration
        question.dependency = item.dependency
        question.auto_recording = item.auto_recording
        question.button1 = item.button1
        question.button_description1 = item.button_description1
        question.button2 = item.button2
        question.button_description2 = item.button_description2
        question.button3 = item.button3
        question.button_description3 = item.button_description3
        question.button4 = item.button4
        question.button_description4 = item.button_description4
        question.button5 = item.button5
        question.button_description5 = item.button_description5
        question.button6 = item.button6
        question.button_description6 = item.button_description6
        question.button7 = item.button7
        question.button_description7 = item.button_description7
        question.button8 = item.button8
        question.button_description8 = item.button_description8
        question.button9 = item.button9
        question.button_description9 = item.button_description9
        question.button10 = item.button10
        question.button_description10 = item.button_description10
        question.button11 = item.button11
        question.button_description11 = item.button_description11
        question.button12 = item.button12
        question.button_description12 = item.button_description12
        question.button13 = item.button13
        question.button_description13 = item.button_description13
        question.button14 = item.button14
        question.button_description14 = item.button_description14
        question.button15 = item.button15
        question.button_description15 = item.button_description15
        
        do {
            try context.save()
        } catch {
            print(error)
        }
    }
    
}
}
*/
