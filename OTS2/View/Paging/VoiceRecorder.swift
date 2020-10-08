//
//  VoiceRecorder.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/1/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import AVFoundation
import AVKit

class VoiceRecorder: NSObject, AVAudioPlayerDelegate {
    var question_id: Int?
    var question_category = ""
    var audioPlayer: AVAudioPlayer?
    var audioRecorder: AVAudioRecorder?

    override init() {
        super.init()
    }


    func load() -> Bool {
        guard let info = ScreeningDataManager.instance.currentInfo() else { return false }
        let audio_directory_path = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] + "/\(info.id)/"


        do {
            try FileManager.default.createDirectory(atPath: audio_directory_path, withIntermediateDirectories: true, attributes: nil)

            let filename = "\(audio_directory_path)" + getAudioFileName()
            let filenameURL = NSURL(fileURLWithPath: filename)

            do {
                audioPlayer = try AVAudioPlayer(contentsOf: filenameURL as URL)
                audioPlayer?.delegate = self
                let audioSession = AVAudioSession.sharedInstance()
                try audioSession.setCategory(AVAudioSession.Category(rawValue: convertFromAVAudioSessionCategory(AVAudioSession.Category.playAndRecord)), mode: audioSession.mode)
                try audioSession.setActive(true)
            } catch {
                return false
            }

            return true
        } catch {
            print(error)
        }

        return false
    }


    func getAudioDirectoryPath() -> String {
        guard let info = ScreeningDataManager.instance.currentInfo() else { return ""}
        return NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] + "/\(info.id)/"
    }

    func audioFileAvailable() -> Bool {
        let audio_directory_path = getAudioDirectoryPath()
        let audioFilePath = "\(audio_directory_path)" + getAudioFileName()


        return FileManager.default.fileExists(atPath: audioFilePath)
    }

    func getAudioFileName() -> String {
        if let id = question_id {
            return "\(question_category) ID:\(id).m4a"
        }

        return "not found"
    }





    var completion:(()->Void)? = nil

    func play(completion: (()->Void)?) {

        if question_id != nil {
            if load() == true {

                if completion != nil {
                    self.completion = completion
                }

                audioPlayer?.play()
            }
        }
    }

    func stopPlaying() {
        audioPlayer?.stop()
        completion?()
        completion = nil
    }

    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {

        completion?()
        completion = nil
    }












    func setupAudioRecorder() {

        // 録音用URLを設定

        let info = ScreeningDataManager.instance.currentInfo()!

        let audio_directory_path = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] + "/\(info.id)/"

        try! FileManager.default.createDirectory(atPath: audio_directory_path, withIntermediateDirectories: true, attributes: nil)

        let aaaaaa = "\(audio_directory_path)" + getAudioFileName()
        let bbbbbb = NSURL(fileURLWithPath: aaaaaa)

        // 録音設定
        let recordSettings: [String: AnyObject] =
            [
                AVFormatIDKey: Int(kAudioFormatMPEG4AAC) as AnyObject,
                AVEncoderAudioQualityKey: AVAudioQuality.low.rawValue as AnyObject,
                AVEncoderBitRateKey: 16000 as AnyObject,
                AVNumberOfChannelsKey: 1 as AnyObject,
                AVSampleRateKey: 8000.0 as AnyObject,
                AVLinearPCMBitDepthKey: 8 as AnyObject
        ]

        do {
            audioRecorder = try AVAudioRecorder(url: bbbbbb as URL, settings: recordSettings)
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(AVAudioSession.Category(rawValue: convertFromAVAudioSessionCategory(AVAudioSession.Category.playAndRecord)), mode: session.mode)
            try session.setActive(true)
        } catch {
            audioRecorder = nil
        }

    }

    /// DocumentsのURLを取得
    func documentsDirectoryURL() -> NSURL {
        let urls = FileManager.default.urls(for: FileManager.SearchPathDirectory.documentDirectory, in: FileManager.SearchPathDomainMask.userDomainMask)

        if urls.isEmpty {
            //
            fatalError("URLs for directory are empty.")
        }

        return urls[0] as NSURL
    }

    func stopRecording() {
        audioRecorder?.stop()
        let session = AVAudioSession.sharedInstance()

        do {
            try session.setActive(false)
        } catch {
            print(error)
        }
    }

}

// Helper function inserted by Swift 4.2 migrator.
fileprivate func convertFromAVAudioSessionCategory(_ input: AVAudioSession.Category) -> String {
    return input.rawValue
}
