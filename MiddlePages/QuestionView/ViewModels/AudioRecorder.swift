//
//  AudioRecorder.swift
//  QuestionView
//
//  Created by Saja Alayadi on 20/12/2021.
//

import Foundation
import SwiftUI
import Combine
import AVFoundation

class AudioRecorder: ObservableObject {
    
    let objectWillChange = PassthroughSubject<AudioRecorder, Never>()
    var audioRecorder: AVAudioRecorder!
    
    
    var recording = false {
            didSet {
                objectWillChange.send(self)
            }
        }
    
    func startRecording(fileName:String) {
        
        print("object start reco")
        //var audioFilename:URL
        let recordingSession = AVAudioSession.sharedInstance()
        
        do {
                    try recordingSession.setCategory(.playAndRecord, mode: .default)
                    try recordingSession.setActive(true)
                } catch {
                    print("Failed to set up recording session")
                }
        
        let documentPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let audioFilename = documentPath.appendingPathComponent(fileName+".mp4")
                 //audioFilename = documentPath.appendingPathComponent("\(Date().toString(dateFormat: "dd-MM-YY_'at'_HH:mm:ss")).m4a")
                
                let settings = [
                    AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
                    AVSampleRateKey: 12000,
                    AVNumberOfChannelsKey: 1,
                    AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
                ]
                
                do {
                    audioRecorder = try AVAudioRecorder(url: audioFilename, settings: settings)
                    audioRecorder.record()

                    recording = true
                } catch {
                    print("Could not start recording")
                }
        //return audioFilename
           
       }
    
    func stopRecording() {
            audioRecorder.stop()
            resetAudioRecorder()
            
            
        }
    
    func resetAudioRecorder() {
        recording = false
    }
    
   

}
