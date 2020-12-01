//
//  ProfileContentView.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/30/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import SwiftUI

struct ProfileContentView: View {
    
    @State private var screenDate = Date()
    @State private var child_firstname = ""
    @State private var child_lastname = ""
    @State private var gender = Gender.all
    @State private var genderSelected = 0
    @State private var child_birthDate = Date()
    @State private var child_age = Date()
    @State private var languages = NativeLanguage.all
    @State private var select_Language = 0
    @State private var ethnicity = Ethnicity.all
    @State private var select_ethnicity = 0
    @State private var clinician_name = ""
    @State private var teachers_name = ""
    @State private var screen_location = ""
    @State private var grade = ""
    @State private var test = Test.all
    @State private var test_passed_selected = 0
    @State private var vision_test_Date = Date()
    @State private var hearing_test_Date = Date()
    @State private var test_failed_selected = 0
    
   
    var dateFormatter: DateFormatter = {
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .medium
        return dateFormatter
    }()
    
    var body: some View {
        Form {
            
            Section(header: Text("child's profile".uppercased())) {
                VStack {
                    DatePicker("Screening Date", selection: $screenDate, displayedComponents: .date)
                    
                    TextFieldInputData(title: "Child's First Name", inputTextField: $child_firstname, spacing: 435, textForTextField: "Enter Child's first name")
                    TextFieldInputData(title: "Child's Last Name", inputTextField: $child_lastname, spacing: 435, textForTextField: "Enter Child's Last Name")
                    
                    HStack(spacing: 100) {
                        Text("Child's gender")
                        Picker("Gender", selection: $genderSelected) {
                            ForEach(0 ..< gender.count) {
                                Text(self.gender[$0])
                            }
                        }
                        .pickerStyle(SegmentedPickerStyle())
                    }
                }
            }
            
            DatePicker("Child's Birthday", selection: $child_birthDate, displayedComponents: .date)
            
            
            DatePicker("Child's Age", selection: $child_age, displayedComponents: .date)
            
            HStack {
                Picker("Native Language", selection: $select_Language) {
                    ForEach(0 ..< languages.count) {
                        Text(self.languages[$0])
                    }
                }
            }
            
            HStack {
                Picker("Child's Ethnicity", selection: $select_ethnicity) {
                    ForEach(0 ..< ethnicity.count) {
                        Text(self.ethnicity[$0])
                    }
                }
            }
            
            Section(header: Text("test environment".uppercased())) {
                
                TextFieldInputData(title: "Clinician's Name", inputTextField: $clinician_name, spacing: 435, textForTextField: "Enter first and last name")
                TextFieldInputData(title: "Teacher's Name", inputTextField: $teachers_name, spacing: 435, textForTextField: "Enter first and last name")
                TextFieldInputData(title: "Screening Location", inputTextField: $screen_location, spacing: 374, textForTextField: "Enter screening location here")
                TextFieldInputData(title: "Grade", inputTextField: $grade, spacing: 340, textForTextField: "Enter child's grade and/or group name/member")
            }
            
            Section(header: Text("related tests".uppercased())) {
                DatePicker("Vision Test Date", selection: $vision_test_Date, displayedComponents: .date)
                
                HStack(spacing: 220) {
                    Text("Vision Test Passed")
                    Picker("Vision Test Passed", selection: $test_passed_selected) {
                        ForEach(0 ..< test.count) {
                            Text(self.test[$0])
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
                
                DatePicker("Hearing Test Date", selection: $hearing_test_Date, displayedComponents: .date)
                
                HStack(spacing: 205) {
                    Text("Hearing Test Passed")
                    Picker("Vision Test Passed", selection: $test_failed_selected) {
                        ForEach(0 ..< test.count) {
                            Text(self.test[$0])
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
            }
        }
        
    }
}

struct ProfileContentView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileContentView()
    }
}

enum Test: Int, CaseIterable, Identifiable {
    case failed, passed
    static let all = Test.allCases.map { $0.name }
}

extension Test {
    var id: UUID {
        return UUID()
    }
    
    var name: String {
        switch self {
        case .passed: return "Passed"
        case .failed: return "Failed"
        }
    }
}

enum Gender: Int, CaseIterable, Identifiable {
    
    case male, female, other
    
    static let all: [String] = Gender.allCases.map({$0.name})
}

extension Gender {
    var id: UUID {
        return UUID()
    }
    
    var name: String {
        switch self {
        case .male: return "Male"
        case .female: return "Female"
        case .other: return "Other"
        }
    }
}
struct TextFieldInputData: View {
    
    var title: String
    @Binding var inputTextField: String
    var spacing: CGFloat
    var textForTextField: String
    
    var body: some View {
        HStack {
            Text(title)
            Spacer(minLength: spacing)
            TextField(textForTextField, text: $inputTextField)
        }
    }
}

enum NativeLanguage: Int, CaseIterable, Identifiable {
    case arabic, armenian, bengali, bulgarian, cherokee, chineseC, chineseS, chineseT, chineseTa, czech, danish, dutch, english, estonian, finnish, french, german, greek, gujarati, hebrew, hindi, hmong, hungarian, ilocano, persian, other
    
    static let all = NativeLanguage.allCases.map({$0.name})
}

enum Ethnicity: Int, CaseIterable, Identifiable {
    case aborigine, african, africanS, alaska, asian, asianE, asianS, asianSA, belizean, european, hispanic, louisiana, melungeon, mestizos, middleEast, middleEastN, middleEastW, mulatto, multiracial, metis, nativeAmerican, other
    static let all = Ethnicity.allCases.map { $0.name }
}

extension Ethnicity {
    var id: UUID {
        return UUID()
    }
    
    var name: String {
        switch self {
        case .aborigine: return "Aborigine"
        case .african: return "African"
        case .africanS: return "African - South African"
        case .alaska: return "Alaska Native"
        case .asian: return "Asian - Central Asian"
        case .asianE: return "Asian - East Asian"
        case .asianS: return "Asian - South Asian"
        case .asianSA: return "Asian - Southeast Asian"
        case .belizean: return "Belizean"
        case .european: return "European"
        case .hispanic: return "Hispanic"
        case .louisiana: return "Louisiana"
        case .melungeon: return "Melungeon"
        case .mestizos: return "Mestizos"
        case .middleEast: return "MiddleEast"
        case .middleEastN: return "MiddleEastern - North African"
        case .middleEastW: return "MiddleEastern - Western Asian"
        case .mulatto: return "Mulatto"
        case .multiracial: return "Multiracial"
        case .metis: return "Metis"
        case .nativeAmerican: return "Native American"
        case .other: return "Other"
        }
    }
}

extension Calendar {
    var month: String {
        return self.month
    }
    var year: String {
        return self.year
    }
}

extension NativeLanguage {
    var id: UUID {
        return UUID()
    }
    
    var name: String {
        switch self {
        case .arabic: return "Arabic"
        case .armenian: return "Armenian"
        case .bengali: return "Bengali"
        case .bulgarian: return "Bulgarian"
        case .cherokee: return "Cherokee"
        case .chineseC: return "Chinese - Cantonese"
        case .chineseS: return "Chinese - Standard Mandarin"
        case .chineseT: return "Chinese - Taishanese"
        case .chineseTa: return "Chinese - Taiwanese"
        case .czech: return "Czech"
        case .danish: return "Danish"
        case .dutch: return "Dutch"
        case .english: return "English"
        case .estonian: return "Estonian"
        case .finnish: return "Finnish"
        case .french: return "French"
        case .german: return "German"
        case .greek: return "Greek"
        case .gujarati: return "Gujarati"
        case .hebrew: return "Hebrew"
        case .hindi: return "Hindi"
        case .hmong: return "Hmong"
        case .hungarian: return "Hungarian"
        case .ilocano: return "Ilocano"
        case .persian: return "Persian"
        case .other: return "Other"
        }
    }
}
