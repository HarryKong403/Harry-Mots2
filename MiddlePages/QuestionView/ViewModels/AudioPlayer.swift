//
//  AudioPlayer.swift
//  QuestionView
//
//  Created by Saja Alayadi on 30/12/2021.
//

import Foundation
import SwiftUI
import Combine
import AVFoundation

class AudioPlayer: NSObject, ObservableObject, AVAudioPlayerDelegate {
    
    let objectWillChange = PassthroughSubject<AudioPlayer, Never>()
    
    var isPlaying = false {
            didSet {
                objectWillChange.send(self)
            }
        }
    
    var audioPlayer: AVAudioPlayer!
    
    func startPlayback (fileName:String) {
        
        //test:
        let documentPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let audioFilename = documentPath.appendingPathComponent(fileName+".mp4")
            
        
        let playbackSession = AVAudioSession.sharedInstance()
        
        // to play the sound on speakers:
        do {
                    try playbackSession.overrideOutputAudioPort(AVAudioSession.PortOverride.speaker)
                } catch {
                    print("Playing over the device's speakers failed")
                }
        
        //play the audio
        do {
                    audioPlayer = try AVAudioPlayer(contentsOf: audioFilename)
                    audioPlayer.delegate = self
                    audioPlayer.play()
                    isPlaying = true
                } catch {
                    print("Playback failed.")
                }
            
        }
    
    func stopPlayback() {
            audioPlayer.stop()
        resetAudioPlayer()
        }
    
    func pausPlayback(){
        audioPlayer.pause()
        //Need more work to be working correctly
        resetAudioPlayer()
    }
    
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
            if flag {
                resetAudioPlayer()
            }
        }
    
    func resetAudioPlayer() {
        isPlaying = false
    }
    
}
