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

    @Environment(\.presentationMode) var mode

    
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
        
        
        Form {
            
//            VStack(alignment: .leading) {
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
                    
                    Toggle(isOn: $is_speech_Enabled.onChange { selected in
                        TextToSpeechEnabled().value = selected
                    }) {
                        Text("Enabled")
                    }
                    
                    
                    // Speed Slider
                    HStack(spacing: 50) {
                        Text(" Speed")
                        
                        Slider(
                            value: $speed_Slider.onChange { selected in
                                TextToSpeechSpeedInValue().value = selected
                            },
                            in: 0 ... 1) { (editing) in
                            is_Slider_editing = editing
                        }
                        
                        
                        Text("\(speed_Slider, specifier: "%.1f")")
                            .foregroundColor(is_Slider_editing ? .red : Color(.systemBlue))
                    }
                    
                    // Pitch Slider
                    HStack(spacing: 50) {
                        Text("   Pitch")
                        Slider(
                            value: $pitch_Slider.onChange { selected in
                                TextToSpeechPitchValue().value = selected
                            },
                            in: 0 ... 1) { (editing) in
                            is_Pitch_Slider_editing = editing
                        }
                        
                        Text("\(pitch_Slider, specifier: "%.1f")")
                            .foregroundColor(is_Pitch_Slider_editing ? .red : Color(.systemBlue))
                    }
                    
                    // Volume Slider
                    HStack(spacing: 50) {
                        Text("Volume")
                        Slider(
                            value: $volume_Slider.onChange { selected in
                                TextToSpeechVolumeValue().value = selected
                            },
                            in: 0 ... 1) { (editing) in
                            is_volume_Slider_editing = editing
                        }
                        
                        Text("\(volume_Slider, specifier: "%.1f")")
                            .foregroundColor(is_volume_Slider_editing ? .red : Color(.systemBlue))
                    }
                }
                Group {
                // Section 3.
                Section(header: Text("audio recording".uppercased())) {
                    
                    Toggle(isOn: $is_audio_recording.onChange { selected in
                        AudioRecordingValue().value = selected
                    }) {
                        Text("Audio recording enabled")
                    }
                    
                    
                    Toggle(isOn: $is_recording_mode.onChange { selected in
                        EnableContinuousRecordingMode().value = selected
                    }) {
                        Text("Enable Continuous Recording Mode")
                    }
                }
                
                
                // Section 4.
                Section(header: Text("minimum instruction".uppercased())) {
                    Toggle(isOn: $min_instruction.onChange { selected in
                        MinimumInstructionValue().value = selected
                    }) {
                        Text("Minimum instruction enabled")
                    }
                }
                
                // Section 5.
                Section(header: Text("user".uppercased())) {
                    HStack {
                        Text("Default clinician's name")
                        Spacer(minLength: 250)
                        TextField("Enter default clinician's first and lastname", text: $clinician_name.onChange { selected in
                            DefaultSpecialistNameValue().value = selected
                        })
                        
                    }
                    
                    HStack {
                        Text("Default email")
                        Spacer(minLength: 350)
                        
                        TextField("Enter default clinician's email address", text: $clinician_email.onChange { selected in
                            DefaultMailAddressValue().value = selected
                        })
                    }
                }
                
                // Section 6.
                Section(header: Text("Question Categories".uppercased()), footer: Text("These options above affect only when you create a new screening data. In other words, questions in existing data will not be changed even if you change question categories")
                            .font(.system(size: 12))) {
                    Toggle(isOn: $show_articulation_ques.onChange { selected in
                        ShowArticulationQuestions().value = selected
                    }) {
                        Text("Show articulation questions")
                    }
                                
                                
                                
                                Toggle(isOn: $only_articulation_ques.onChange { selected in
                                    OnlyDoArticulationQuestions().value = selected
                                }) {
                                    Text("Only do articulation questions")
                                }
                                
                                
                                Toggle(isOn: $grammatical_ques.onChange { selected in
                                    ShowGrammaticalQuestions().value = selected
                                }) {
                                    Text("Show grammatical questions")
                                }
                            }
                
                Toggle(isOn: $only_articulation_ques.onChange { selected in
                    OnlyDoArticulationQuestions().value = selected
                }) {
                    Text("Only do articulation questions")
                }
                
                
                Toggle(isOn: $grammatical_ques.onChange { selected in
                    ShowArticulationQuestions().value = selected
                }) {
                    Text("Show grammatical questions")
                }
                
            }
            
            
            // Section 7.
            Section(header: Text("student".uppercased())) {
                
                Stepper(value: $min_percentage_pass_student, in: 10...80) { (_) in
                    PassPercentageValue().value = self.min_percentage_pass_student
                } label: {
                    HStack(spacing: 380) {
                        Text("Minimum percentage to pass")
                        Text("%\(self.min_percentage_pass_student)")
                    }
                }
                
            }
            
            // Section 8.
            Section(header: Text("administrator settings".uppercased()), footer: Text("This function requires Internet connection.")) {
                NavigationLink(destination: MySignUpVC()) {
                    Text("Sign up")
                        .bold()
                        .foregroundColor(Color(.systemBlue))
                }
                
            }
            
        }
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

