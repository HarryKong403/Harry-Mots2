//
//  Speacker.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/1/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation
import UIKit
import AVFoundation

class TextToSpeech: NSObject, AVSpeechSynthesizerDelegate {
    
    static let sharedInstance = TextToSpeech()
    var synthesizer = AVSpeechSynthesizer()
    var completion:(()->Void)?
    
    private override init() {
        super.init()
        synthesizer.delegate = self
    }
    
    func speak(string: String, rate: Float = 1.0, delay: Double, completion: (()->Void)?) {

        do {
            let audioSession = AVAudioSession.sharedInstance()
            try audioSession.setCategory(AVAudioSession.Category(rawValue: convertFromAVAudioSessionCategory(AVAudioSession.Category.playAndRecord)), mode: audioSession.mode)
            try audioSession.setActive(true)

            if TextToSpeechEnabled().value == true {
                let utterance = AVSpeechUtterance(string: string)
                utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
                
                utterance.rate = TextToSpeechSpeedInValue().value * rate
                utterance.pitchMultiplier = TextToSpeechPitchValue().value
                utterance.volume = TextToSpeechVolumeValue().value
                
                utterance.preUtteranceDelay = TimeInterval(delay)
                
                synthesizer.speak(utterance)
                completion?()
            }
        }
            
        catch {
        }
        
    }
    
    func stopSpeaking() {
        synthesizer.stopSpeaking(at: AVSpeechBoundary.immediate)
        synthesizer = AVSpeechSynthesizer()
        synthesizer.delegate = self
    }
    
    private func speechSynthesizer(synthesizer: AVSpeechSynthesizer, didFinishSpeechUtterance utterance: AVSpeechUtterance) {
        completion?()
    }
    
}

// Helper function inserted by Swift 4.2 migrator.
fileprivate func convertFromAVAudioSessionCategory(_ input: AVAudioSession.Category) -> String {
    return input.rawValue
}
