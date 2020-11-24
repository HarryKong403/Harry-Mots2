//
//  SettingStore.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/23/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import Foundation
import Combine

class SettingStore: ObservableObject {
    
    init() {
        UserDefaults.standard.register(defaults: [
            "UserDefault.Standard.speech_enabled" : true,
            "UserDefault.Standard.speed_slider" : 0.0,
            "UserDefault.Standard.slider_editing": false,
            "UserDefault.Standard.pitch_slider": 0.0,
            "UserDefault.Standard.picth_slider_editing": false,
            "UserDefault.Standard.volume_slider": 0.0,
            "UserDefault.Standard.volume_slider_editing": false,
            "UserDefault.Standard.audio_recording": true,
            "UserDefault.Standard.recording_mode": true,
            "UserDefault.Standard.min_instruction": true,
            "UserDefault.Standard.clinician_name": "",
            "UserDefault.Standard.clinician_email": "",
            "UserDefault.Standard.articulation_ques": true,
            "UserDefault.Standard.only_articulation_ques": true,
            "UserDefault.Standard.grammatical_ques": true,
            "UserDefault.Standard.min_percentage_pass_student": 80
        ])
    }
    
    @Published var is_speech_Enabled: Bool = UserDefaults.standard.bool(forKey: "UserDefault.Standard.speech_enabled") {
        didSet {
            UserDefaults.standard.set(is_speech_Enabled, forKey: "UserDefault.Standard.speech_enabled")
        }
    }
    
    @Published var speed_Slider: Double = UserDefaults.standard.double(forKey: "UserDefault.Standard.speed_slider") {
        didSet {
            UserDefaults.standard.set(speed_Slider, forKey: "UserDefault.Standard.speed_slider")
        }
    }
    
    @Published var is_Slider_editing: Bool = UserDefaults.standard.bool(forKey: "UserDefault.Standard.slider_editing") {
        didSet {
            UserDefaults.standard.set(is_Slider_editing, forKey: "UserDefault.Standard.slider_editing")
        }
    }
    
    @Published var pitch_Slider: Double = UserDefaults.standard.double(forKey: "UserDefault.Standard.pitch_slider") {
        didSet {
            UserDefaults.standard.set(pitch_Slider, forKey: "UserDefault.Standard.pitch_slider")
        }
    }
    
    @Published var is_Pitch_Slider_editing: Bool = UserDefaults.standard.bool(forKey: "UserDefault.Standard.picth_slider_editing") {
        didSet {
            UserDefaults.standard.set(is_Pitch_Slider_editing, forKey: "UserDefault.Standard.picth_slider_editing")
        }
    }
    
    @Published var volume_Slider: Double = UserDefaults.standard.double(forKey: "UserDefault.Standard.volume_slider") {
        didSet {
            UserDefaults.standard.set(volume_Slider, forKey: "UserDefault.Standard.volume_slider")
        }
    }
    
    @Published var is_volume_Slider_editing: Bool = UserDefaults.standard.bool(forKey: "UserDefault.Standard.volume_slider_editing") {
        didSet {
            UserDefaults.standard.set(is_volume_Slider_editing, forKey: "UserDefault.Standard.volume_slider_editing")
        }
    }
    
    @Published var is_audio_recording: Bool = UserDefaults.standard.bool(forKey: "UserDefault.Standard.audio_recording") {
        didSet {
            UserDefaults.standard.set(is_audio_recording, forKey: "UserDefault.Standard.audio_recording")
        }
    }
    
    @Published var is_recording_mode: Bool = UserDefaults.standard.bool(forKey: "UserDefault.Standard.recording_mode"){
        didSet {
            UserDefaults.standard.set(is_recording_mode, forKey: "UserDefault.Standard.recording_mode")
        }
    }
    
    @Published var min_instruction: Bool = UserDefaults.standard.bool(forKey: "UserDefault.Standard.min_instruction") {
        didSet {
            UserDefaults.standard.set(min_instruction, forKey: "UserDefault.Standard.min_instruction")
        }
    }
    
    @Published var clinician_name: String = UserDefaults.standard.string(forKey: "UserDefault.Standard.clinician_name") ?? "" {
        didSet {
            UserDefaults.standard.set(clinician_name, forKey: "UserDefault.Standard.clinician_name")
        }
    }
    
    @Published var clinician_email: String = UserDefaults.standard.string(forKey: "UserDefault.Standard.clinician_email") ?? "" {
        didSet {
            UserDefaults.standard.set(clinician_email, forKey: "UserDefault.Standard.clinician_email")
        }
    }
    
    @Published var show_articulation_ques: Bool = UserDefaults.standard.bool(forKey: "UserDefault.Standard.articulation_ques") {
        didSet {
            UserDefaults.standard.set(show_articulation_ques, forKey: "UserDefault.Standard.articulation_ques")
        }
    }
    
    @Published var only_articulation_ques: Bool = UserDefaults.standard.bool(forKey: "UserDefault.Standard.only_articulation_ques") {
        didSet {
            UserDefaults.standard.set(only_articulation_ques, forKey: "UserDefault.Standard.only_articulation_ques")
        }
    }
    
    @Published var grammatical_ques: Bool = UserDefaults.standard.bool(forKey: "UserDefault.Standard.grammatical_ques") {
        didSet {
            UserDefaults.standard.set(grammatical_ques, forKey: "UserDefault.Standard.grammatical_ques")
        }
    }
    
    @Published  var min_percentage_pass_student: Int = UserDefaults.standard.integer(forKey: "UserDefault.Standard.min_percentage_pass_student") {
        didSet {
            UserDefaults.standard.set(min_percentage_pass_student, forKey: "UserDefault.Standard.min_percentage_pass_student")
        }
    }
}
