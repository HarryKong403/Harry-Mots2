//
//  ContentModel.swift
//  QuestionView
//
//  Created by mac on 11/14/21.
//

import Foundation
import SwiftUI

class ContentModel: ObservableObject {
    
    @Published var models = [Model]()
    
    @Published var currentQuestion: Content?
    var currentQuestionIndex = 0
    
    @Published var currentModel: Model?
    var currentRowIndex = 0
    
 
    
    init(){
        
        getLocalData()
        findCurrentRow()
        beginTest()
    }
    
    
    func  getLocalData() {
      
            
           
            
            // Get a url path to the json file, we use the "withextension as we will be parsing the additional style data
            let jsonUrl = Bundle.main.url(forResource: "csvjson", withExtension: "json") // You can put a breakpoint here to test if you are parsing the data correctly, remerber, if you run into errors, you probably did not map your model properly
            
            do {
            // Read the file into a data object
                let jsonData = try Data(contentsOf: jsonUrl!)
           // Try to decode the json into an array of modules
            let jsonDecoder = JSONDecoder()
            let models =  try  jsonDecoder.decode([Model].self, from: jsonData)
            
                self.models =  models // once you can po modules in the console after you run the simulator, you successfully parsed the data.
                
            }
            catch{
                print("could'nt parse local data")
            }
            
             
//            //parse the style data
//
//            let styleUrl = Bundle.main.url(forResource: "style", withExtension: "html")
//
//            do{
//                //Read the file into a data object, leave it as data object and do not decode it as it is not actually a JSON object
//                let styleData = try Data(contentsOf: styleUrl!)
//                self.styleData = styleData
//            }
//            catch{
//                print("could'nt parse style data")
//            }
//
        }
    
    func findCurrentRow(){
        
        for index in 0..<models.count{
            if models[index].id == currentQuestionIndex {
                currentRowIndex = index
                break
            }
        }
        
        currentModel = models[currentRowIndex]
       
    }
    
    func beginTest() {
        
        findCurrentRow()
        currentQuestionIndex = 0
        
        if currentModel?.content.answers.count ?? 0 > 0 {
            currentQuestion = currentModel?.content
        }
        
    }
    
    
    func nextQuestion() {
        
        currentQuestionIndex += 1
        findCurrentRow()
        
        if currentQuestionIndex < currentModel!.content.answers.count {
            currentQuestion = currentModel?.content
        }
        
        else {
            currentQuestionIndex = 0
            currentQuestion = currentModel?.content
        }
        
        
        
        
    }
    
    
}

