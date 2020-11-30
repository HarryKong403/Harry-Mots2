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
    
    var dateFormatter: DateFormatter = {
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .medium
        return dateFormatter
    }()
    
    var body: some View {
        Form {
            
            Section(header: Text("child's profile".uppercased())) {
                VStack {
                    DatePicker(selection: $screenDate, in: ...Date(), displayedComponents: .date) {
                        Text("Screening Date")
                    }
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
        }
    }
}

struct ProfileContentView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileContentView()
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
