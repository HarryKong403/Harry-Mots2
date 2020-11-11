//
//  AudioRecorder.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 10/1/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import AVFoundation
import AVKit

class AudioRecorder2: NSObject {
    var recorder: AVAudioRecorder?

    static let instance = AudioRecorder2()

    var recording = false

    func record(category_name: String) {

        let url = createURL( category_name: category_name )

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
             recorder = try AVAudioRecorder(url: url as URL, settings: recordSettings) 
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(AVAudioSession.Category(rawValue: convertFromAVAudioSessionCategory(AVAudioSession.Category.playAndRecord)), mode: session.mode)
            try session.setActive(true)

            recording = true
            recorder?.record()
        } catch {
            recorder = nil
        }
    }

    func createURL( category_name: String ) -> NSURL {

        if let info = ScreeningDataManager.instance.currentInfo() {
            let audio_directory_path = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] + "/\(info.id)/"

            try! FileManager.default.createDirectory(atPath: audio_directory_path, withIntermediateDirectories: true, attributes: nil)

            let dateFormatter = DateFormatter()
            dateFormatter.dateStyle = .long
            dateFormatter.timeStyle = .long

            let filename_without_extension = "\(audio_directory_path)\(category_name)"
            var count = 0
            while true {
                if count == 0 {
                    if FileManager.default.fileExists(atPath: filename_without_extension + ".m4a") {
                        count = 1
                    } else {
                        break
                    }
                } else {
                    if FileManager.default.fileExists(atPath: filename_without_extension + "\(count)" + ".m4a") {
                        count += 1
                    } else {
                        break
                    }
                }
            }

            let filepath: String

            if count == 0 {
                filepath = filename_without_extension + ".m4a"
            } else {
                filepath = filename_without_extension + "\(count)" + ".m4a"
            }

            return NSURL(fileURLWithPath: filepath)
        }

        return NSURL()
    }



    func stop() {
        recorder?.stop()
        recording = false
    }



    func list() -> [String] {

        var filelist = [String]()

        if let info = ScreeningDataManager.instance.currentInfo() {
            let manager = FileManager.default
            let audio_directory_path = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] + "/\(info.id)/"

            do {
                let list = try manager.contentsOfDirectory(atPath: audio_directory_path)

                for each in list {
                    if each.hasSuffix("m4a") {
                        filelist.append(each)
                    }
                }

            } catch _ as NSError {
            }
        }

        return filelist
    }



    func getAVPlayerViewControllerAtIndex(index: Int) -> AVPlayerViewController {
        let playerViewController = AVPlayerViewController()

        if let info = ScreeningDataManager.instance.currentInfo() {
            let audio_directory_path = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] + "/\(info.id)/"

            let filelist = list()
            let filepath = audio_directory_path + filelist[index]
            let url = NSURL(fileURLWithPath: filepath)

            let player = AVPlayer(url: url as URL)
            playerViewController.player = player
        }

        return playerViewController
    }


    func deleteFilesAtIndexes(indexPathes: [IndexPath]) {
        let filelist = list()
        var files_to_be_deleted = [String]()

        if let info = ScreeningDataManager.instance.currentInfo() {
            let manager = FileManager.default
            let audio_directory_path = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] + "/\(info.id)/"

            for path in indexPathes {
                let filename = audio_directory_path + filelist[path.row]
                files_to_be_deleted.append(filename)
            }

            for each in files_to_be_deleted {
                do {
                    try manager.removeItem(atPath: each)
                } catch {

                }
            }
        }
    }


    func deleteAllFiles() {
        let filelist = list()

        if let info = ScreeningDataManager.instance.currentInfo() {
            let manager = FileManager.default
            let audio_directory_path = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] + "/\(info.id)/"

            for each in filelist {
                do {
                    try manager.removeItem(atPath: audio_directory_path + each)
                } catch {

                }
            }
        }
    }
}

// Helper function inserted by Swift 4.2 migrator.
fileprivate func convertFromAVAudioSessionCategory(_ input: AVAudioSession.Category) -> String {
    return input.rawValue
}

