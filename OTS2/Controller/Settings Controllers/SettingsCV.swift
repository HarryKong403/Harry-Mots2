//
//  SettingsCV.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/23/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import SwiftUI
import Combine
import CoreData

struct SettingsCV: View {
<<<<<<< HEAD
 
=======
    
    @Environment(\.presentationMode) var mode
>>>>>>> swiftUI
    
    @State private var is_speech_Enabled = true
    @State private var speed_Slider: Float = 0.0
    @State private var is_Slider_editing = false
    @State private var pitch_Slider: Float = 0.0
    @State private var is_Pitch_Slider_editing = false
    @State private var volume_Slider: Float = 0.0
    @State private var is_volume_Slider_editing = false
    @State private var is_audio_recording = true
    @State private var is_recording_mode = true
    @State private var min_instruction = true
    @State private var clinician_name = ""
    @State private var clinician_email = ""
    @State private var show_articulation_ques = true
    @State private var only_articulation_ques = true
    @State private var grammatical_ques = true
    @State private var min_percentage_pass_student = 80
    
    
    var body: some View {
<<<<<<< HEAD
        
=======
    
>>>>>>> swiftUI
        Form {
            
            // section 1.
            Section(header: Text("statistics settings".uppercased())) {
                NavigationLink(destination: MyStatisticsVC()) {
                    Text("Open statistics page (for report generation)")
                        .bold()
                        .foregroundColor(Color(.systemBlue))
                }
            }
            
            // section 2.
            Section(header: Text("text-to-speech".uppercased())) {
    
                Toggle(isOn: $is_speech_Enabled) {
                    Text("Enabled")
                }
                .onTapGesture {
                    TextToSpeechEnabled().value = self.is_speech_Enabled
                }
                
                // Speed Slider
                HStack(spacing: 50) {
                    Text(" Speed")
                    
                    Slider(
                        value: $speed_Slider,
                        in: 0 ... 1) { (editing) in
                        is_Slider_editing = editing
                        TextToSpeechSpeedInValue().value = self.speed_Slider
                    }
                    .onTapGesture {
                        TextToSpeechSpeedInValue().value = self.speed_Slider
                    }
                    
                    Text("\(speed_Slider, specifier: "%.1f")")
                        .foregroundColor(is_Slider_editing ? .red : Color(.systemBlue))
                }
                
                // Pitch Slider
                HStack(spacing: 50) {
                    Text("   Pitch")
                    Slider(
                        value: $pitch_Slider,
                        in: 0 ... 1) { (editing) in
                        is_Pitch_Slider_editing = editing
                        TextToSpeechPitchValue().value = self.pitch_Slider
                    }
                    .onTapGesture {
                        TextToSpeechPitchValue().value = self.pitch_Slider
                    }
                    
                    Text("\(pitch_Slider, specifier: "%.1f")")
                        .foregroundColor(is_Pitch_Slider_editing ? .red : Color(.systemBlue))
                }
                
                // Volume Slider
                HStack(spacing: 50) {
                    Text("Volume")
                    Slider(
                        value: $volume_Slider,
                        in: 0 ... 1) { (editing) in
                        is_volume_Slider_editing = editing
                        TextToSpeechVolumeValue().value = self.volume_Slider
                    }
                    .onTapGesture {
                        TextToSpeechVolumeValue().value = self.volume_Slider
                    }
                    
                    Text("\(volume_Slider, specifier: "%.1f")")
                        .foregroundColor(is_volume_Slider_editing ? .red : Color(.systemBlue))
                }
            }
            
            // Section 3.
            Section(header: Text("audio recording".uppercased())) {
                
                Toggle(isOn: $is_audio_recording) {
                    Text("Audio recording enabled")
                }
                .onTapGesture {
                    AudioRecordingValue().value = self.is_audio_recording
                }
                
                Toggle(isOn: $is_recording_mode) {
                    Text("Enable Continuous Recording Mode")
                }
                .onTapGesture {
                    EnableContinuousRecordingMode().value = self.is_recording_mode
                }
<<<<<<< HEAD
                
=======
>>>>>>> swiftUI
            }
            
            
            // Section 4.
            Section(header: Text("minimum instruction".uppercased())) {
                Toggle(isOn: $min_instruction) {
                    Text("Minimum instruction enabled")
                }
                .onTapGesture {
                    MinimumInstructionValue().value = self.min_instruction
                }
<<<<<<< HEAD
                
=======
>>>>>>> swiftUI
            }
            
            // Section 5.
            Section(header: Text("user".uppercased())) {
                HStack {
                    Text("Default clinician's name")
                    Spacer(minLength: 250)
<<<<<<< HEAD
                    TextField("Enter default clinician's first and lastname", text: $clinician_name)
                        .onTapGesture {
                            DefaultSpecialistNameValue().value = self.clinician_name
                        }
=======
                    TextField("Enter default clinician's first and lastname", text: $clinician_name, onCommit:  {
                        DefaultSpecialistNameValue().value = self.clinician_name
                    })
>>>>>>> swiftUI
                }
                
                HStack {
                    Text("Default email")
                    Spacer(minLength: 350)
<<<<<<< HEAD
                    TextField("Enter default clinician's email address", text: $clinician_email)
                        .onTapGesture {
                            DefaultMailAddressValue().value = self.clinician_email
                        }
=======
                    TextField("Enter default clinician's email address", text: $clinician_email, onCommit:  {
                        DefaultMailAddressValue().value = self.clinician_email
                    })
>>>>>>> swiftUI
                }
            }
            
            // Section 6.
            Section(header: Text("Question Categories".uppercased()), footer: Text("These options above affect only when you create a new screening data. In other words, questions in existing data will not be changed even if you change question categories")
                        .font(.system(size: 12))) {
                Toggle(isOn: $show_articulation_ques) {
                    Text("Show articulation questions")
                }
                .onTapGesture {
                    ShowArticulationQuestions().value = self.show_articulation_ques
                }
                
                Toggle(isOn: $only_articulation_ques) {
                    Text("Only do articulation questions")
                }
                .onTapGesture {
                    OnlyDoArticulationQuestions().value = self.only_articulation_ques
                }
                
                Toggle(isOn: $grammatical_ques) {
                    Text("Show grammatical questions")
                }
                .onTapGesture {
<<<<<<< HEAD
                    ShowGrammaticalQuestions().value = self.grammatical_ques
                }
                
=======
                    ShowArticulationQuestions().value = self.grammatical_ques
                }
>>>>>>> swiftUI
            }
            
            // Section 7.
            Section(header: Text("student".uppercased())) {
<<<<<<< HEAD
                
=======

>>>>>>> swiftUI
                Stepper(value: $min_percentage_pass_student, in: 10...80) { (_) in
                    PassPercentageValue().value = self.min_percentage_pass_student
                } label: {
                    HStack(spacing: 380) {
                        Text("Minimum percentage to pass")
                        Text("%\(self.min_percentage_pass_student)")
                    }
                }
                
                
            }
            
        }
<<<<<<< HEAD
        
        
        
=======
>>>>>>> swiftUI
    }
}

struct SettingsCV_Previews: PreviewProvider {
    static var previews: some View {
        SettingsCV()
    }
}

// MARK: - Show StatisticsViewController
struct MyStatisticsVC: UIViewControllerRepresentable {
    
    typealias UIViewControllerType = UINavigationController
    
    func makeUIViewController(context: Context) -> UINavigationController {
        let vc = StatisticsViewController()
        let nav = UINavigationController(rootViewController: vc)
        return nav
    }
    
    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {
        
    }
}

// MARK: Show SignupViewController
struct MySignUpVC: UIViewControllerRepresentable {
    
    func makeUIViewController(context: Context) -> SignupViewController {
        let vc = SignupViewController()
        return vc
    }
    
    func updateUIViewController(_ uiViewController: SignupViewController, context: Context) {
        
    }
    
    typealias UIViewControllerType = SignupViewController
    
    
}

