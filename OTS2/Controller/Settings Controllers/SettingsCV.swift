//
//  SettingsCV.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/23/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import SwiftUI
import Combine

struct SettingsCV: View {
    
    @Environment(\.presentationMode) var mode
    @EnvironmentObject var settingStore: SettingStore
    
    @State private var is_speech_Enabled = true
    @State private var speed_Slider = 0.0
    @State private var is_Slider_editing = false
    @State private var pitch_Slider = 0.0
    @State private var is_Pitch_Slider_editing = false
    @State private var volume_Slider = 0.0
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
        Group {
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
                
                // Speed Slider
                HStack(spacing: 50) {
                    Text(" Speed")
                    Slider(
                        value: $speed_Slider,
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
                        value: $pitch_Slider,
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
                        value: $volume_Slider,
                        in: 0 ... 1) { (editing) in
                        is_volume_Slider_editing = editing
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
                
                Toggle(isOn: $is_recording_mode) {
                    Text("Enable Continuous Recording Mode")
                }
                
            }
            
            
            // Section 4.
            Section(header: Text("minimum instruction".uppercased())) {
                Toggle(isOn: $min_instruction) {
                    Text("Minimum instruction enabled")
                }
                
            }
            
            // Section 5.
            Section(header: Text("user".uppercased())) {
                HStack {
                    Text("Default clinician's name")
                    Spacer(minLength: 250)
                    TextField("Enter default clinician's first and lastname", text: $clinician_name)
                    
                }
                
                HStack {
                    Text("Default email")
                    Spacer(minLength: 350)
                    TextField("Enter default clinician's email address", text: $clinician_email)
                    
                }
            }
            
            // Section 6.
            Section(header: Text("Question Categories".uppercased()), footer: Text("These options above affect only when you create a new screening data. In other words, questions in existing data will not be changed even if you change question categories")
                        .font(.system(size: 12))) {
                Toggle(isOn: $show_articulation_ques) {
                    Text("Show articulation questions")
                }
                
                Toggle(isOn: $only_articulation_ques) {
                    Text("Only do articulation questions")
                }
                
                Toggle(isOn: $grammatical_ques) {
                    Text("Show grammatical questions")
                }
                
            }
            
            // Section 7.
            Section(header: Text("student".uppercased())) {
                Stepper {
                    self.min_percentage_pass_student += 10
                    if self.min_percentage_pass_student > 80 {
                        self.min_percentage_pass_student = 80
                    }
                } onDecrement: {
                    self.min_percentage_pass_student -= 10
                    if self.min_percentage_pass_student < 10 {
                        self.min_percentage_pass_student = 10
                    }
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
     /*   .onAppear() {
            self.is_speech_Enabled = self.settingStore.is_speech_Enabled
            self.speed_Slider = self.settingStore.speed_Slider
            self.is_Slider_editing = self.settingStore.is_Slider_editing
            self.pitch_Slider = self.settingStore.pitch_Slider
            self.is_Pitch_Slider_editing = self.settingStore.is_Pitch_Slider_editing
            self.volume_Slider = self.settingStore.volume_Slider
            self.is_volume_Slider_editing = self.settingStore.is_volume_Slider_editing
            self.is_audio_recording = self.settingStore.is_audio_recording
            self.is_recording_mode = self.settingStore.is_recording_mode
            self.min_instruction = self.settingStore.min_instruction
            self.clinician_name = self.settingStore.clinician_name
            self.clinician_email = self.settingStore.clinician_email
            self.show_articulation_ques = self.settingStore.show_articulation_ques
            self.only_articulation_ques = self.settingStore.only_articulation_ques
            self.grammatical_ques = self.settingStore.grammatical_ques
            self.min_percentage_pass_student = self.settingStore.min_percentage_pass_student
            print(self.min_percentage_pass_student)
            print(self.clinician_email)
        } */
        }
        Button {
            self.settingStore.is_speech_Enabled = self.is_speech_Enabled
            self.settingStore.speed_Slider = self.speed_Slider
            self.settingStore.is_Slider_editing = self.is_Slider_editing
            self.settingStore.pitch_Slider = self.pitch_Slider
            self.settingStore.is_Pitch_Slider_editing = self.is_Pitch_Slider_editing
            self.settingStore.volume_Slider = self.volume_Slider
            self.settingStore.is_volume_Slider_editing = self.is_volume_Slider_editing
            self.settingStore.is_audio_recording = self.is_audio_recording
            self.settingStore.is_recording_mode = self.is_recording_mode
            self.settingStore.min_instruction = self.min_instruction
            self.settingStore.clinician_name = self.clinician_name
            self.settingStore.clinician_email = self.clinician_email
            self.settingStore.show_articulation_ques = self.show_articulation_ques
            self.settingStore.grammatical_ques = self.grammatical_ques
            self.settingStore.min_percentage_pass_student = self.min_percentage_pass_student
            self.mode.wrappedValue.dismiss()
        } label: {
            Text("Save")
                .font(.title)
                .foregroundColor(Color(.systemGreen))
        }

    }
}

struct SettingsCV_Previews: PreviewProvider {
    static var previews: some View {
        SettingsCV().environmentObject(SettingStore())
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

