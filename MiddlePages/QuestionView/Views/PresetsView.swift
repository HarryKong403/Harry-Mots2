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
            Section(header: Text("Preset Information")) {
                TextFieldsView(fieldName: $specialistFirstName, fieldPlaceHolder: "Specialist's first name", fieldLeftHolder: "Specialist's First Name")
                TextFieldsView(fieldName: $specialistMiddleName, fieldPlaceHolder: "Specialist's Middle name", fieldLeftHolder: "Specialist's Middle Name (Optional)")
                TextFieldsView(fieldName: $specialistLastName, fieldPlaceHolder: "Specialist Last Name", fieldLeftHolder: "Specialist Last Name")
                TextFieldsView(fieldName: $specialistInfo, fieldPlaceHolder: "Specialist's Email", fieldLeftHolder: "Specialist's Email")
                    .keyboardType(.emailAddress)
                TextFieldsView(fieldName: $teacherFirstName, fieldPlaceHolder: "Teacher First Name", fieldLeftHolder: "Teacher/Primary Care Physcian First Name")
                TextFieldsView(fieldName: $teacherMiddleName, fieldPlaceHolder: "Teacher Middle Name", fieldLeftHolder: "Teacher/Primary Care Physcian Middle Name (Optional)")
                TextFieldsView(fieldName: $teacherLastName, fieldPlaceHolder: "Teacher Last Name", fieldLeftHolder: "Teacher/Primary Care Physcian Last Name")
                TextFieldsView(fieldName: $teacherInfo, fieldPlaceHolder: "Teacher's Email", fieldLeftHolder: "Teacher/Primary Care Physcian Email")
                        .keyboardType(.emailAddress)
                Group {
                TextFieldsView(fieldName: $parentFirstName, fieldPlaceHolder: "Parent Name", fieldLeftHolder: "Parent First Name")
                    TextFieldsView(fieldName: $parentMiddleName, fieldPlaceHolder: "Parent Middle Name", fieldLeftHolder: "Parent Middle Name (Optional)")
                TextFieldsView(fieldName: $parentLastName, fieldPlaceHolder: "Parent Name", fieldLeftHolder: "Parent Last Name")
                    TextFieldsView(fieldName: $parentInfo, fieldPlaceHolder: "Parent's Email", fieldLeftHolder: "Parent Email")
                        .keyboardType(.emailAddress)
                    Group {
                TextFieldsView(fieldName: $parent2FirstName, fieldPlaceHolder: "Parent First Name", fieldLeftHolder: "Parent 2 First Name")
                        TextFieldsView(fieldName: $parent2MiddleName, fieldPlaceHolder: "Parent 2 Middle Name", fieldLeftHolder: "Parent 2 Middle Name (Optional)")
                    TextFieldsView(fieldName: $parent2LastName, fieldPlaceHolder: "Parent Last Name", fieldLeftHolder: "Parent 2 Last Name")
                    TextFieldsView(fieldName: $parent2Info, fieldPlaceHolder: "Parent's Email", fieldLeftHolder: "Parent 2 Email")
                        .keyboardType(.emailAddress)
                Group {
                TextFieldsView(fieldName: $organizationName, fieldPlaceHolder: "Organization Name", fieldLeftHolder: "Organization Name")
                TextFieldsView(fieldName: $organizationInfo, fieldPlaceHolder: "Organization Email", fieldLeftHolder: "Organization Email")
                    TextFieldsView(fieldName: $departmentName, fieldPlaceHolder: "Department Name", fieldLeftHolder: "Department Name")
                    TextFieldsView(fieldName: $country, fieldPlaceHolder: "Enter Country", fieldLeftHolder: "Country")
                TextFieldsView(fieldName: $city, fieldPlaceHolder: "Enter City", fieldLeftHolder: "City")
                    TextFieldsView(fieldName: $state, fieldPlaceHolder: "State/Prefecture", fieldLeftHolder: "State/Prefecture")
                    TextFieldsView(fieldName: $zipCode, fieldPlaceHolder: "Enter Zip Code/Postal Code", fieldLeftHolder: "Zip Code/Postal Code")
                }
            }
                }
        }
        }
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
