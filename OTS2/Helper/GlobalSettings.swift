//
//  GlobalSettings.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 9/17/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import UIKit
import AVFoundation
import Eureka


class GlobalSettings: NSObject {
    
    static let sharedInstance = GlobalSettings()

    let greenColor = UIColor(red: CGFloat(0) / 255.0, green: CGFloat(191) / 255.0, blue: CGFloat(57) / 255.0, alpha: 1)
    var questionID = 0
    var welcomeIsSpoken = false
}

// MARK: - Admin's email

class AdminsEmail {
    var value: String {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: String(describing: Mirror(reflecting: self).subjectType)) as? String
            if let currentValue = v {
                return currentValue
            } else {
                return ""
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: String(describing: Mirror(reflecting: self).subjectType))
        }
    }
}

// MARK: - Admin's password

class AdminsPassword {
    var value: String {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: String(describing: Mirror(reflecting: self).subjectType)) as? String
            if let currentValue = v {
                return currentValue
            } else {
                return ""
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: String(describing: Mirror(reflecting: self).subjectType))
        }
    }
}

// MARK: - Audio Recording

class AudioRecordingValue {
    var value: Bool {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: "AudioRecordingValue") as? Bool
            if let currentValue = v {
                return currentValue
            } else {
                return true
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: "AudioRecordingValue")
        }
    }
}

// MARK: - Default Mail Address

class DefaultMailAddressValue {
    var value: String {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: "DefaultMailAddressValue") as? String
            if let currentValue = v {
                return currentValue
            } else {
                return ""
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: "DefaultMailAddressValue")
        }
    }
}

// MARK: - Default Specialist's Name

class DefaultSpecialistNameValue {
    var value: String {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: "DefaultSpecialistNameValue") as? String
            if let currentValue = v {
                return currentValue
            } else {
                return ""
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: "DefaultSpecialistNameValue")
        }
    }
}

// MARK: - Enable Continuous Recording Mode

class EnableContinuousRecordingMode {
    var value: Bool {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: String(describing: Mirror(reflecting: self).subjectType)) as? Bool
            if let currentValue = v {
                return currentValue
            } else {
                return false
            }
        }
        
        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: String(describing: Mirror(reflecting: self).subjectType))
        }
    }
}

// MARK: - First Launch

class FirstLaunch {
    var hasInitiated: Bool {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: "FirstLaunchValue") as? Bool
            if let currentValue = v {
                return currentValue
            } else {
                return true
            }
            
        }
        
        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: "FirstLaunchValue")
        }
    }
}

// MARK: - Graph Generation Preference

class GraphGenerationPreference {
    var value: Dictionary<String, String> {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: String(describing: Mirror(reflecting: self).subjectType)) as? Dictionary<String, String>
            if let currentValue = v {
                return currentValue
            } else {
                return Dictionary<String, String>()
            }
        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: String(describing: Mirror(reflecting: self).subjectType))
        }
    }
}

// MARK: - Language

class LanguageValue {
    var value: String {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: "LanguageValue") as? String
            if let currentValue = v {
                return currentValue
            } else {
                return "English_US"
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: "LanguageValue")
        }
    }
}

// MARK: - 最後に入力したプロフィール (Last entered profile)

class 最後に入力したプロフィール {
    var value: Dictionary<String, String> {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: String(describing: Mirror(reflecting: self).subjectType)) as? Dictionary<String, String>
            if let currentValue = v {
                return currentValue
            } else {
                return Dictionary<String, String>()
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: String(describing: Mirror(reflecting: self).subjectType))
        }
    }
}

// MARK: - Minumum Instruction

class MinimumInstructionValue {
    var value: Bool {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: "MinimumInstructionValue") as? Bool
            if let currentValue = v {
                return currentValue
            } else {
                return false
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: "MinimumInstructionValue")
        }
    }
}

// MARK: - Only do articulation questions

class OnlyDoArticulationQuestions {
    var value: Bool {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: String(describing: Mirror(reflecting: self).subjectType)) as? Bool
            if let currentValue = v {
                return currentValue
            } else {
                return false
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: String(describing: Mirror(reflecting: self).subjectType))
        }
    }
}

// MARK: - Pass percentage

class PassPercentageValue {
    var value: Int {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: "PassPercentageValue") as? Int
            if let currentValue = v {
                return currentValue
            } else {
                return 80
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: "PassPercentageValue")
        }
    }
}

// MARK: - Show Articulation Questions

class ShowArticulationQuestions {
    var value: Bool {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: String(describing: Mirror(reflecting: self).subjectType)) as? Bool
            if let currentValue = v {
                return currentValue
            } else {
                return true
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: String(describing: Mirror(reflecting: self).subjectType))
        }
    }
}

// MARK: - Show Grammatical Questions

class ShowGrammaticalQuestions {
    var value: Bool {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: "ShowGrammaticalQuestions") as? Bool
            if let currentValue = v {
                return currentValue
            } else {
                return true
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: "ShowGrammaticalQuestions")
        }
    }
}

// MARK: - Sort in Loading Screen

class SortInLoadingScreen {
    var value: String {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: "SortInLoadingScreen") as? String
            if let currentValue = v {
                return currentValue
            } else {
                return "Dates"
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: "SortInLoadingScreen")
        }
    }
}

// MARK: - Text To Speech Speed In Adult Mode

class TextToSpeechEnabled {
    var value: Bool {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: "TextToSpeechEnabled") as? Bool
            if let currentValue = v {
                return currentValue
            } else {
                return false
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: "TextToSpeechEnabled")
        }
    }
}

// MARK: - Text To Speech Pitch

class TextToSpeechPitchValue {
    var value: Float {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: "TextToSpeechPitchValue") as? Float
            if let currentValue = v {
                return currentValue
            } else {
                return 1.0
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: "TextToSpeechPitchValue")
        }
    }
}

// MARK: - Text To Speech Speed In Adult Mode

class TextToSpeechSpeedInValue {
    var value: Float {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: "TextToSpeechSpeedInValue") as? Float
            if let currentValue = v {
                return currentValue
            } else {
                return AVSpeechUtteranceDefaultSpeechRate
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: "TextToSpeechSpeedInValue")
        }
    }
}

// MARK: - Text To Speech Volume

class TextToSpeechVolumeValue {
    var value: Float {
        get {
            let ud = UserDefaults.standard
            let v = ud.object(forKey: "TextToSpeechVolumeValue") as? Float
            if let currentValue = v {
                return currentValue
            } else {
                return 1.0
            }

        }

        set(newValue) {
            let ud = UserDefaults.standard
            ud.set(newValue, forKey: "TextToSpeechVolumeValue")
        }
    }
}
