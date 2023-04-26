//
//  SignUpView.swift
//  MiddlePages
//
//  Created by Marcus Grant on 10/22/22.
//

import SwiftUI

struct SignUpView: View {
    
    
    @State private var firstName = ""
    @State private var middleName = ""
    @State private var lastName = ""
    @State private var pronouns = ""
    @State private var role = ""
    @State private var organizationName = ""
    @State private var department = ""
    @State private var siteName = ""
    @State private var groupName = ""
    @State private var address1 = ""
    @State private var address2 = ""
    @State private var city = ""
    @State private var state = ""
    @State private var country = ""
    @State private var zipCode = ""
    @State private var phoneNumber = ""
    @State private var alternativePhone = ""
    @State private var emailAddress = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var pronouns1 = 0
    @State private var roles1 = 0
    
    let prnouns = [
        "",
        "His",
        "Her",
        "Other"
    ]
    
    let roles = [
        "",
        "CEO",
        "CTO",
        "CFO",
        "Law Enforcement",
        "Specialist",
        "Healthcare Institution Representative",
        "School Representive",
        "Teacher",
        "Parent / Close Relative",
        "PCP - Primary Care Physician",
        "Press / Mass Media Representative",
        "Potential Invester",
        "Potential Volunteer",
        "Pontential Supporter",
        "Others"
    ]
    
    
    
    var body: some View {
        VStack {
            Text("Sign-up")
                .font(.title2)
                .fontWeight(.semibold)
            VStack(alignment: .leading) {
                Button(action: showLoginView) {
                    Text("< Back")
                }
                .padding(.horizontal)
                Form {
                    Section(header: Text("Name")) {
                        TextFieldsView(fieldName: $firstName, fieldPlaceHolder: "Enter First Name", fieldLeftHolder: "First Name", isRequired: true)
                        TextFieldsView(fieldName: $middleName, fieldPlaceHolder: "Enter Middle Name", fieldLeftHolder: "Middle Name")
                        TextFieldsView(fieldName: $lastName, fieldPlaceHolder: "Enter Last Name", fieldLeftHolder: "Last Name", isRequired: true)
                        Picker(selection: $pronouns1, label: Text("Pronouns")) {
                            ForEach(0 ..< prnouns.count) {
                                Text("\(self.prnouns[$0])")
                            }
                        }
                        Picker(selection: $roles1, label: Text("Role")) {
                            ForEach(0 ..< roles.count) {
                                Text("\(self.roles[$0])")
                            }
                        }
                        
                    }
                    
                    Section(header: Text("Work")) {
                        TextFieldsView(fieldName: $organizationName, fieldPlaceHolder: "Enter Organization Name", fieldLeftHolder: "Organization Name",isRequired: true)
                        TextFieldsView(fieldName: $department, fieldPlaceHolder: "Enter Department Name", fieldLeftHolder: "Department")
                        TextFieldsView(fieldName: $siteName, fieldPlaceHolder: "Enter Site Name", fieldLeftHolder: "Site Name")
                        TextFieldsView(fieldName: $groupName, fieldPlaceHolder: "Enter Group Name", fieldLeftHolder: "Group Name")
                    }
                    
                    Section(header: Text("Location")) {
                        TextFieldsView(fieldName: $address1, fieldPlaceHolder: "Enter Address", fieldLeftHolder: "Address")
                        TextFieldsView(fieldName: $address2, fieldPlaceHolder: "Enter Address 2", fieldLeftHolder: "Address 2")
                        TextFieldsView(fieldName: $city, fieldPlaceHolder: "Enter City", fieldLeftHolder: "City")
                        TextFieldsView(fieldName: $state, fieldPlaceHolder: "Enter State", fieldLeftHolder: "State", isRequired: true)
                        TextFieldsView(fieldName: $country, fieldPlaceHolder: "Enter Country", fieldLeftHolder: "Country", isRequired: true)
                        TextFieldsView(fieldName: $zipCode, fieldPlaceHolder: "Enter Zip code", fieldLeftHolder: "Zip code/Postal code")
                        TextFieldsView(fieldName: $phoneNumber, fieldPlaceHolder: "Enter Phone Number", fieldLeftHolder: "Phone Number")
                        TextFieldsView(fieldName: $alternativePhone, fieldPlaceHolder: "Enter Alternative Phone", fieldLeftHolder: "Alternative Phone Number")
                    }
                    
                    Section(header: Text("Create Login"), footer: Text("Password must contain at least 8 characters, 1 number, and 1 special character (e.g. '$', '%', '@').")) {
                        TextFieldsView(fieldName: $emailAddress, fieldPlaceHolder: "Enter Email Address", fieldLeftHolder: "Email Address", isRequired: true)
                            .keyboardType(.emailAddress)
                        TextFieldsView(fieldName: $password, fieldPlaceHolder: "Enter Password", fieldLeftHolder: "Password")
                        TextFieldsView(fieldName: $confirmPassword, fieldPlaceHolder: "Enter Password", fieldLeftHolder: "Confirm Password")
                    }
                    HStack {
                        Button {
                            
                        } label: {
                            Text("Download CSV")
                        }
                        Button {
                            
                        } label: {
                            Text("Upload CSV")
                        }
                    }
                    
                    Button {
                        
                    } label: {
                        Text("Register")
                    }
                }
                .themed("Sign Up")
                
            }
        }
        .background(Color.background.ignoresSafeArea())
    }
}

func showLoginView() {
    if let window = UIApplication.shared.windows.first {
        window.rootViewController = UIHostingController(rootView: LoginView())
        window.makeKeyAndVisible()
    }
}

struct SignUpView_Previews: PreviewProvider {
    static var previews: some View {
        SignUpView()
    }
}
