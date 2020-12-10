//
//  ProfileContentView.swift
//  OTS2
//
//  Created by Avisa Poshtkouhi on 11/30/20.
//  Copyright © 2020 Avisa Poshtkouhi. All rights reserved.
//

import SwiftUI

struct ProfileContentView: View {
    
    @Environment(\.managedObjectContext) var context
    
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
        
        VStack {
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
                
            
            // Fix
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
        
            // Save Button Here
            Button(action: {
               
                self.addProfile(screenDate, child_firstname, child_lastname, gender[genderSelected], child_birthDate, child_age, language: languages[select_Language], ethnicity: ethnicity[select_ethnicity], clinician_name, teachers_name, screen_location, grade, test[test_passed_selected], vision_test_Date, hearing_test: test[test_failed_selected], hearing_test_Date)
            }) {
                Text("Save")
                    .font(.system(.headline, design: .rounded))
                    .frame(minWidth: 0, maxWidth: .infinity)
                    .padding()
                    .foregroundColor(.white)
                    .background(Color.purple)
                    .cornerRadius(10)
            }
            .padding(.bottom)
            .padding(.horizontal, 20)
        
        }
      
    }
    
   
    private func addProfile(_ screenDate: Date, _ child_firstname: String, _ child_lastname: String, _ gender: String, _ child_birthDate: Date, _ child_Age: Date, language: String, ethnicity: String, _ clinician_name: String, _ teachers_name: String, _ screen_location: String, _ grade: String, _ vision_test: String, _ vision_test_date: Date, hearing_test: String, _ hearing_test_date: Date) {
        
        let dataItem = ScreeningData(context: context)
        dataItem.screening_date = screenDate
        dataItem.student_name = child_firstname
        dataItem.family_name = child_lastname
        dataItem.gender = gender
        dataItem.date_of_birth = child_birthDate
        dataItem.specialist_name = clinician_name
        dataItem.teachers_name = teachers_name
        dataItem.room = screen_location
        dataItem.grade = grade
        dataItem.vision_result = vision_test
        dataItem.vision_test_date = vision_test_date
        dataItem.hearing_result = hearing_test
        dataItem.hearing_test_date = hearing_test_date
        
        do {
            try context.save()
        } catch {
            print(error)
        }
    }
}

struct ProfileContentView_Previews: PreviewProvider {
    
    static var previews: some View {
        let context = ((UIApplication.shared.delegate) as! AppDelegate).persistentContainer.viewContext
        ProfileContentView().environment(\.managedObjectContext, context)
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


extension Binding {
    func onChange(_ handler: @escaping (Value) -> Void) -> Binding<Value> {
        return Binding(
            get: {self.wrappedValue},
            set: { selection in
                self.wrappedValue = selection
                handler(selection)
            })
    }
}
