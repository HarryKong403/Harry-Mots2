//
//  SettingsView.swift
//  MiddlePages
//
//  Created by Marcus Grant on 10/22/22.
//

import SwiftUI

struct SettingsView: View {
    @State private var speed = 1.0
    @State private var pitch = 1.0
    @State private var volume = 5.0
    @State private var isEditing = false
    @State var isOn1: Bool = false
    @State var isOn2: Bool = false
    @State var isOn3: Bool = false
    @State var isOn4: Bool = false
    @State var isOn5: Bool = false
    @State var isOn6: Bool = false
    @State var isOn7: Bool = false
    @State private var clinicianName = ""
    @State private var defaultEmail = ""
    @State private var percentageToPass = 80
    @State private var showLoginView = false
    @State var showStatisticsView = false
    
    
    var body: some View {
         if showStatisticsView {
            StatisticsReportView()
             
        } else {
            VStack {
                Text("Settings")
                    .font(.title2)
                    .fontWeight(.semibold)
            
            VStack(alignment: .leading) {
                Button(action: showButtonsView) {
                    Text("< Back")
                }
                .padding(.horizontal)
                
        Form {
            Section(header: Text("Text-To-Speach")) {
                HStack {
                Text("Enabled")
                    Toggle("", isOn: $isOn1)
                }
                VStack {
                    HStack {
                        Text("Speed")
                        Slider(
                            value: $speed,
                            in: 1...5,
                            onEditingChanged: { editing in
                                isEditing = editing
                            })
                        Text("\(speed, specifier: "%.0f")")
                }
                    }
                HStack {
                    Text("Pitch")
                    Slider(value: $pitch, in: 0...5, onEditingChanged: { editing in
                        isEditing = editing
                    })
                    Text("\(pitch, specifier: "%.0f")")
                }
                HStack {
                    Text("Volume")
                    Slider(value: $volume, in: 0...10, onEditingChanged: { editing in
                        isEditing = editing
                    })
                    Text("\(volume, specifier: "%.0f")")
                }
            }
            
            Section(header: Text("Audio Recording")) {
                HStack {
                    Text("Audio recording enabled")
                    Toggle("", isOn: $isOn2)
                }
                HStack {
                    Text("Enable Continuous Recording Mode")
                    Toggle("", isOn: $isOn3)
                }
            }
            Section(header: Text("Minimum Instruction")) {
                HStack {
                    Text("Minimum Instruction Enabled")
                    Toggle("", isOn: $isOn4)
                }
            }
            
            Section(header: Text("Question settings"), footer: Text("These options above affect only when you create a new screening data. In other words, questions in existing data will not be changed even if you change question settings.")) {
                HStack {
                    Text("Show articulation questions")
                    Toggle("", isOn: $isOn5)
                }
                HStack {
                    Text("Only do articulation questions")
                    Toggle("", isOn: $isOn6)
                }
                HStack {
                    Text("Show grammatical questions")
                    Toggle("", isOn: $isOn7)
                }
            }
            Section(header: Text("Student")) {
                HStack(spacing: 667) {
                    Text("Minimum percentage to pass")
                    Stepper("\(percentageToPass)%", value: $percentageToPass, in: 0...100, step: 10)
                }
            }
    }
        }
            }
        }
    }
}
func showButtonsView() {
    if let window = UIApplication.shared.windows.first {
        window.rootViewController = UIHostingController(rootView: ButtonsView())
        window.makeKeyAndVisible()
    }
}


struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
    }
}
