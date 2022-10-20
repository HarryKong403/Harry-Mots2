//
//  ContentModel.swift
//  QuestionView
//
//  Created by mac on 11/14/21.
//

import Foundation
import SwiftUI
import AVFoundation


class ContentModel: ObservableObject {
    
    @Published var models = [Model]()
    
    @Published var currentQuestion: Content?
    var currentQuestionIndex = 0
    
    @Published var currentModel: Model?
    var currentRowIndex = 0
    var numberOfCorrectAnswers = 0
    var numberOfWrongAnswers = 0
    //screeing progress circle:
    @Published  var totalNumberQuestions=40.00//change this to be from the actual data once we have the data reterival
    @Published  var currentQuestionNumber=0.00
    
    @Published var selectedAnswerIndex: Int?
    @Published var noteText:String = ""
    @Published var selectedImage: UIImage?
    
    //Timer:
    @Published var timeCounter: Int = 0
    var timerCountTo: Int = 60 //change this to be from the actual data once we have the data reterival
    let timer = Timer
        .publish(every: 1, on: .main, in: .common)
        .autoconnect()
    
    //to pause the timer
    @Published var timerStateRunning = true
    
    //text to speech for repeat button
    @Published var numberOfRepetation = 0
        // ** need to add code for the narative repeat once we have the sound data
    //tts settings can be updated from settings
    @Published var ttsPitchMultiplier : Float = 1.0
    @Published var ttsRate : Float = 0.5
    @Published var ttsVoice = "en-US"
    @Published var ttsVolume : Float = 40

    // Hint
    @Published var hintPopoverShown = false
    
    //Audio Recorder
    @Published var audioAvilable = false // if there is an audio, enable the play button
    
    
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
        currentQuestionNumber += 1
        findCurrentRow()
        
        if currentQuestionIndex < currentModel!.content.answers.count {
            currentQuestion = currentModel?.content
        }
        
        else {
            currentQuestionIndex = 0
            currentQuestion = currentModel?.content
        }
        
        
    }// end of func nextQuestion
    
    func getProgress() -> Double {
        return (currentQuestionNumber / totalNumberQuestions)
    }

    
    // calculate the ratio of correct answers for the progress bar view
    func getCorrectAnswerRatio() -> Double {
        return Double(numberOfCorrectAnswers) / totalNumberQuestions
    }
    
    // calculate the ratio of wrong answers for the progress bar view
    func getWrongAnswerRatio() -> Double {
        return Double(numberOfWrongAnswers) / totalNumberQuestions
    }
    
    //
    func resetAnswerCount() {
        numberOfCorrectAnswers = 0
        numberOfWrongAnswers = 0
        currentQuestionNumber = 0.0
    }
    
    //to read out the current question
    func textToSpeech(textToRead : String){
        //set up tts
        let speechSynthesizer  = AVSpeechSynthesizer()
        let utterance = AVSpeechUtterance(string: textToRead)
        utterance.pitchMultiplier = ttsPitchMultiplier
        utterance.rate = ttsRate
        utterance.voice = AVSpeechSynthesisVoice(language: ttsVoice)
        utterance.volume = ttsVolume
        
        
        //speak the text
        speechSynthesizer.speak(utterance)
    }
    
    func resetQuizProgress(){
        timeCounter = 0
        timerStateRunning = true
        hintPopoverShown = false
        audioAvilable = false
        selectedAnswerIndex = nil
        noteText = ""
        selectedImage=nil
        
    }
    
}

