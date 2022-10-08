//
//  QuestionViewViewModel.swift
//  MiddlePages
//
//  Created by Janeta Paul Vincent Paul on 10/8/22.
//

import Foundation
import SwiftUI
import AVFoundation

class QuestionViewViewModel : ObservableObject{
    
    
    func textToSpeech(textToRead : String){
        //set up tts
        let speechSynthesizer  = AVSpeechSynthesizer()
        let utterance = AVSpeechUtterance(string: textToRead)
        utterance.pitchMultiplier = 1.0
        utterance.rate = 0.5
        utterance.voice = AVSpeechSynthesisVoice(language: "en-GB")
        
        
        //speak the text
        speechSynthesizer.speak(utterance)
    }
}
