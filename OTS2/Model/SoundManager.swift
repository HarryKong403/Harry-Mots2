//
//  SoundManager.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/11/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation
import AVFoundation


class SoundManager: NSObject, AVAudioPlayerDelegate {
    
    static let shared = SoundManager()
    var player: AVAudioPlayer? = nil
    var queue = StringQueue()
    
    func add(filename: String) {
        queue.append(item: filename)
    }
    
    func play() {
        
        if let filename = queue.shift() {
            
            let ext = (filename as NSString).pathExtension
            let name = (filename as NSString).deletingPathExtension
            
            let audioSession = AVAudioSession.sharedInstance()
            do {
                
                try audioSession.setCategory(AVAudioSession.Category(rawValue: convertFromAVAudioSessionCategory(AVAudioSession.Category.playAndRecord)))
                try audioSession.setActive(true)
                
            } catch {
                print("SoundManager/audioSession: - Error")
            }
            
            if let url = Bundle.main.url(forResource: name, withExtension: ext) {
                
                do {
                    player = try AVAudioPlayer(contentsOf: url)
                    player?.play()
                    player?.delegate = self
                } catch {
                    print("SoundManager/AVAudioPlayer: - Error")
                }
            }
        }
    }
    
    func stop() {
        if let p = player {
            p.stop()
        }
    }
    
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        play()
    }
}

// Helper function inserted by Swift 4.2 migrator.
fileprivate func convertFromAVAudioSessionCategory(_ input: AVAudioSession.Category) -> String {
    return input.rawValue
}
