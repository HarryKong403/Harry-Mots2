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
        parseCSVFile()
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

extension AppDelegate {
    
    func openCSV(fileName:String, fileType: String)-> String!{
       guard let filepath = Bundle.main.path(forResource: fileName, ofType: fileType)
           else {
               return nil
       }
       do {
           let contents = try String(contentsOfFile: filepath, encoding: .utf8)

           return contents
       } catch {
           print("File Read Error for file \(filepath)")
           return nil
       }
   }
    
    func parseCSVFile() {
     
        let dataString = openCSV(fileName: "slps2", fileType: "csv")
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
        let question = ScreeningDataQuestion(context: context)
            question.id = Int(item.id)! as NSNumber
            question.category_id = Int(item.category_id)! as NSNumber
            question.tts_id = Int(item.tts_id)! as NSNumber
            question.age = Int(item.age)! as NSNumber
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
            question.question_type = Int(item.question_type)! as NSNumber
            question.max_selection = Int(item.max_selection)! as NSNumber
            question.duration = Int(item.duration)! as NSNumber
            question.dependency = Int(item.dependency)! as NSNumber
            question.auto_recording = item.auto_recording
            var buttons: Set<ScreeningDataButton> = []
            let button1 = ScreeningDataButton(context: context)
            button1.picture = item.button1
            button1.button_description = item.button_description1
            buttons.insert(button1)
            
            let button2 = ScreeningDataButton(context: context)
            button2.picture = item.button2
            button2.button_description = item.button_description2
            buttons.insert(button2)
            
            let button3 = ScreeningDataButton(context: context)
            button3.picture = item.button3
            button3.button_description = item.button_description3
            buttons.insert(button3)
            
            let button4 = ScreeningDataButton(context: context)
            button4.picture = item.button4
            button4.button_description = item.button_description4
            buttons.insert(button4)
            
            let button5 = ScreeningDataButton(context: context)
            button5.picture = item.button5
            button5.button_description = item.button_description5
            buttons.insert(button5)
            
            let button6 = ScreeningDataButton(context: context)
            button6.picture = item.button6
            button6.button_description = item.button_description6
            buttons.insert(button6)
            
            let button7 = ScreeningDataButton(context: context)
            button7.picture = item.button7
            button7.button_description = item.button_description7
            buttons.insert(button7)
            
            let button8 = ScreeningDataButton(context: context)
            button8.picture = item.button8
            button8.button_description = item.button_description8
            buttons.insert(button8)
            
            let button9 = ScreeningDataButton(context: context)
            button9.picture = item.button9
            button9.button_description = item.button_description9
            buttons.insert(button9)
            
            let button10 = ScreeningDataButton(context: context)
            button10.picture = item.button10
            button10.button_description = item.button_description10
            buttons.insert(button10)
            
            let button11 = ScreeningDataButton(context: context)
            button11.picture = item.button11
            button11.button_description = item.button_description11
            buttons.insert(button11)
            
            let button12 = ScreeningDataButton(context: context)
            button12.picture = item.button12
            button12.button_description = item.button_description12
            buttons.insert(button12)
            
            let button13 = ScreeningDataButton(context: context)
            button13.picture = item.button13
            button13.button_description = item.button_description13
            buttons.insert(button13)
            
            let button14 = ScreeningDataButton(context: context)
            button14.picture = item.button14
            button14.button_description = item.button_description14
            buttons.insert(button14)
            
            let button15 = ScreeningDataButton(context: context)
            button15.picture = item.button15
            button15.button_description = item.button_description15
            buttons.insert(button15)
            
            question.buttons = buttons
            do {
                try context.save()
            } catch {
                print(error)
            }
        }
        
    }
    
    func removeData() {
        // Remove the existing items
        let fetchRequest = NSFetchRequest<ScreeningDataQuestion>(entityName: "ScreeningDataQuestion")
        let context = persistentContainer.viewContext

        do {

            let questions = try context.fetch(fetchRequest)
        
            for question in questions {
                context.delete(question)
            }
            
            saveContext()
            
        } catch {
            print(error)
        }
    }

}

