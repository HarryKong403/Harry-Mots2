//
//  PresetsView.swift
//  MiddlePages
//
//  Created by Marcus Grant on 10/22/22.
//

import SwiftUI

struct PresetsView: View {
    
    @State private var specialistFirstName = ""
    @State private var specialistMiddleName = ""
    @State private var specialistLastName = ""
    @State private var teacherFirstName = ""
    @State private var teacherMiddleName = ""
    @State private var teacherLastName = ""
    @State private var parentFirstName = ""
    @State private var parentMiddleName = ""
    @State private var parentLastName = ""
    @State private var parent2FirstName = ""
    @State private var parent2MiddleName = ""
    @State private var parent2LastName = ""
    @State private var specialistInfo = ""
    @State private var teacherInfo = ""
    @State private var parentInfo = ""
    @State private var organizationName = ""
    @State private var organizationInfo = ""
    @State private var departmentName = ""
    @State private var city = ""
    @State private var state = ""
    @State private var zipCode = ""
    @State private var parent2Info = ""
    @State private var country = ""
    var body: some View {
        VStack {
            Text("Presets")
                .font(.title2)
                .fontWeight(.semibold)
            VStack(alignment: .leading) {
                Button(action: showButtonsView) {
                    Text("< Back")
                }
                .padding(.horizontal)
                
                Form {
                    Section(header: Text("Preset Information"))
                    {
                        TextFieldsView(fieldName: $specialistFirstName, fieldPlaceHolder: "", fieldLeftHolder: "Specialist's First Name")
                        TextFieldsView(fieldName: $specialistMiddleName, fieldPlaceHolder: "", fieldLeftHolder: "Specialist's Middle Name (Optional)")
                        TextFieldsView(fieldName: $specialistLastName, fieldPlaceHolder: "", fieldLeftHolder: "Specialist Last Name")
                        TextFieldsView(fieldName: $specialistInfo, fieldPlaceHolder: "", fieldLeftHolder: "Specialist's Email")
                            .keyboardType(.emailAddress)
                        TextFieldsView(fieldName: $teacherFirstName, fieldPlaceHolder: "", fieldLeftHolder: "Teacher/Primary Care Physcian First Name")
                        TextFieldsView(fieldName: $teacherMiddleName, fieldPlaceHolder: "", fieldLeftHolder: "Teacher/Primary Care Physcian Middle Name (Optional)")
                        TextFieldsView(fieldName: $teacherLastName, fieldPlaceHolder: "", fieldLeftHolder: "Teacher/Primary Care Physcian Last Name")
                        TextFieldsView(fieldName: $teacherInfo, fieldPlaceHolder: "", fieldLeftHolder: "Teacher/Primary Care Physcian Email")
                                .keyboardType(.emailAddress)
                        Group {
                            TextFieldsView(fieldName: $parentFirstName, fieldPlaceHolder: "", fieldLeftHolder: "Caretaker First Name")
                            TextFieldsView(fieldName: $parentMiddleName, fieldPlaceHolder: "", fieldLeftHolder: "Caretaker Middle Name (Optional)")
                            TextFieldsView(fieldName: $parentLastName, fieldPlaceHolder: "", fieldLeftHolder: "Caretaker Last Name")
                            TextFieldsView(fieldName: $parentInfo, fieldPlaceHolder: "", fieldLeftHolder: "Caretaker Email")
                                .keyboardType(.emailAddress)
                            Group {
                                TextFieldsView(fieldName: $parent2FirstName, fieldPlaceHolder: "", fieldLeftHolder: "Caretaker 2 First Name")
                                TextFieldsView(fieldName: $parent2MiddleName, fieldPlaceHolder: "", fieldLeftHolder: "Caretaker 2 Middle Name (Optional)")
                                TextFieldsView(fieldName: $parent2LastName, fieldPlaceHolder: "", fieldLeftHolder: "Caretaker 2 Last Name")
                                TextFieldsView(fieldName: $parent2Info, fieldPlaceHolder: "", fieldLeftHolder: "Caretaker 2 Email")
                                    .keyboardType(.emailAddress)
                                Group {
                                    TextFieldsView(fieldName: $organizationName, fieldPlaceHolder: "", fieldLeftHolder: "Organization Name")
                                    TextFieldsView(fieldName: $organizationInfo, fieldPlaceHolder: "", fieldLeftHolder: "Organization Email")
                                    TextFieldsView(fieldName: $departmentName, fieldPlaceHolder: "", fieldLeftHolder: "Department Name")
                                    TextFieldsView(fieldName: $country, fieldPlaceHolder: "", fieldLeftHolder: "Country")
                                    TextFieldsView(fieldName: $city, fieldPlaceHolder: "", fieldLeftHolder: "City")
                                    TextFieldsView(fieldName: $state, fieldPlaceHolder: "", fieldLeftHolder: "State/Province/Prefecture")
                                    TextFieldsView(fieldName: $zipCode, fieldPlaceHolder: "", fieldLeftHolder: "Zip Code/Postal Code")
                                }
                            }
                        }
                    }
                    .listRowBackground(Color.background)
                }
                .themed("Sign Up")
            }
        }
    }
}
func showButtonsView3() {
    if let window = UIApplication.shared.windows.first {
        window.rootViewController = UIHostingController(rootView: ButtonsView())
        window.makeKeyAndVisible()
    }
}

struct PresetsView_Previews: PreviewProvider {
    static var previews: some View {
        PresetsView()
    }
}
