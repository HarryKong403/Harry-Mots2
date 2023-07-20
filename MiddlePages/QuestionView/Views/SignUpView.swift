//
//  SignUpView.swift
//  MiddlePages
//
//  Created by Marcus Grant on 10/22/22.
//

//Test push

import SwiftUI

struct SignUpView: View {
    @Environment(\.managedObjectContext) var moc
    
    @State private var firstName = ""
    @State private var middleName = ""
    @State private var lastName = ""
    @State private var emailAddress = ""
    @State private var validEmail = false
    @State private var country = ""
    @State private var state = ""
    @State private var selectedState = ""
    @State private var city = ""
    @State private var roles1 = 0
    @State private var title = ""
    @State private var organizationName = ""
    @State private var validOrganizationName = false
    @State private var phoneNumber = ""
    @State private var countryCode = 0
    @State private var validPhoneNumber = true
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var matchingPassword = false
    @State private var validPassword = [false, false, false, false]
    @State private var passwordCriteria = ["Must have a minimum of 8 characters", "Must contain at least one number", "Must contain at least one letter", "Must contain at least one special character (!, @, #, $, &, *, ?)"]
    
    
    let roles = [
        "Select",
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
    
    let countryCodes = [
        "+1",
        "+44"
    ]
    
    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                HStack {
                    Button(action: showLoginView) {
                        Text("< Back")
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                    
                    Button(action: showHomePage) {
                        Image(systemName: "house.fill")
                            .padding(.horizontal)
                            .font(.title2)
                    }
                }
                .padding(.top)
                
                Group {
                    Text("Create An Account")
                        .font(.inriaBold)
                        .padding(.top)
                    HStack {
                        Text("*")
                            .foregroundColor(.accentColor)
                        Text("indicates a required field")
                            .foregroundColor(.gray)
                    }
                    .font(.custom("InriaSans-Regular", fixedSize: 24))
                }
                .padding(.horizontal, 80)

                Form {
                    Group {
                        TextFieldsView(fieldName: $firstName, fieldPlaceHolder: "", fieldLeftHolder: "First Name", isRequired: true)
                        
                        TextFieldsView(fieldName: $middleName, fieldPlaceHolder: "", fieldLeftHolder: "Middle Name")

                        TextFieldsView(fieldName: $lastName, fieldPlaceHolder: "", fieldLeftHolder: "Last Name", isRequired: true)

                        VStack(alignment: .leading) {
                            TextFieldsView(fieldName: $emailAddress, fieldPlaceHolder: "", fieldLeftHolder: "Email Address", isRequired: true)
                                    .keyboardType(.emailAddress)
                                    .onChange(of: emailAddress) { newValue in
                                        if emailAddress.contains("@") {
                                            validEmail = true
                                        } else {
                                            validEmail = false
                                        }
                                    }
                            
                            if validEmail == false {
                                HStack {
                                    Image(systemName: "xmark")
                                    Text("Invalid email")
                                }
                                .foregroundColor(.accentColor)
                            }
                        }
                        .listRowBackground(Color.background)
                    }
                    .padding(.horizontal, 50)
                    
                    Group {
                        Section(header: HStack {
                            Text("Country")
                                .foregroundColor(.black)
                            Text("*")
                                .foregroundColor(.accentColor)
                        }) {
                            Picker("", selection: $country) {
                                Text("Select")
                                    .tag("")
                                ForEach(LocationViewModel.countries.sorted { $0 < $1 }, id: \.self) { country in
                                    Text(country)
                                        .tag(country)
                                }
                            }
                            .padding(.trailing, 20)
                            .frame(minHeight: 80)
                            .listRowBackground(Color.background)
                            .overlay(RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.black)
                            )
                            .padding(.top, -10)
                        }
                        .textCase(nil)

                        Section(header: HStack {
                            Text("State/Province/Prefecture")
                                .foregroundColor(.black)
                            Text("*")
                                .foregroundColor(.accentColor)
                        }) {
                            Group {
                                if country == "Canada" {
                                    Picker("", selection: $selectedState) {
                                        ForEach(LocationViewModel.CANProvinces.entries, id: \.self) { state in
                                            Text(state.rawValue)
                                                .tag(state.rawValue)
                                        }
                                    }
                                } else if country == "United Kingdom" {
                                    Picker("", selection: $selectedState) {
                                        ForEach(LocationViewModel.UKProvinces.entries, id: \.self) { state in
                                            Text(state.rawValue)
                                                .tag(state.rawValue)
                                        }
                                    }
                                } else if country == "United States" {
                                    Picker("", selection: $selectedState) {
                                        ForEach(LocationViewModel.USStates.entries, id: \.self) { state in
                                            Text(state.rawValue)
                                                .tag(state.rawValue)
                                        }
                                    }
                                } else {
                                    Picker("", selection: $state) {
                                        Text("Select")
                                            .tag("")
                                        Text("Other")
                                            .tag("Other")
                                    }
                                }
                            }
                            .padding(.trailing, 20)
                            .frame(minHeight: 80)
                            .listRowBackground(Color.background)
                            .overlay(RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.black)
                            )
                            .padding(.top, -10)
                        }
                        .textCase(nil)

                        TextFieldsView(fieldName: $city, fieldPlaceHolder: "", fieldLeftHolder: "City/Town")
                    }
                    .padding(.horizontal, 50)
                    
                    Group {
                        Section(header: HStack {
                            Text("Role")
                                .foregroundColor(.black)
                            Text("*")
                                .foregroundColor(.accentColor)
                        }) {
                            Picker("", selection: $roles1) {
                                ForEach(0 ..< roles.count) {
                                    Text("\(self.roles[$0])")
                                }
                            }
                            .padding(.trailing, 20)
                            .frame(minHeight: 80)
                            .listRowBackground(Color.background)
                            .overlay(RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.black)
                            )
                            .padding(.top, -10)
                        }
                        .textCase(nil)
                        
                        TextFieldsView(fieldName: $title, fieldPlaceHolder: "", fieldLeftHolder: "Title", isRequired: true)
                        
                        VStack(alignment: .leading) {
                            TextFieldsView(fieldName: $organizationName, fieldPlaceHolder: "", fieldLeftHolder: "Organization Name", isRequired: true)
                                .autocorrectionDisabled(true)
                                .onChange(of: organizationName) { newValue in
                                    if organizationName.count > 1 {
                                        validOrganizationName = true
                                    } else {
                                        validOrganizationName = false
                                    }
                                }
                            
                            if validOrganizationName == false {
                                HStack {
                                    Image(systemName: "xmark")
                                    Text("Organization Name must contain at least 2 characters")
                                }
                                .foregroundColor(.accentColor)
                            }
                        }
                        .listRowBackground(Color.background)
                        
                        
                        VStack(alignment: .leading) {
                            Text("Phone Number")
                            HStack {
                                Menu {
                                    Picker("", selection: $countryCode) {
                                        ForEach(0 ..< countryCodes.count) {
                                            Text("\(self.countryCodes[$0])")
                                        }
                                    }
                                } label: {
                                    Text("\(countryCodes[countryCode])")
                                        .foregroundColor(.black)
                                }
                                .frame(width: 80)
                                .padding()
                                .overlay(RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.black)
                                )
                                .padding(.top, -10)
                                
                                TextFieldsView(fieldName: $phoneNumber, fieldPlaceHolder: "XXXX...", fieldLeftHolder: "")
                                    .keyboardType(.decimalPad)
                                    .onChange(of: phoneNumber) { newValue in
                                        if phoneNumber.count < 1 {
                                            validPhoneNumber = true
                                        } else if phoneNumber.count >= 1 && phoneNumber.count < 6 {
                                            validPhoneNumber = false
                                        } else {
                                            if NSPredicate(format: "SELF MATCHES %@", "(^[0-9-]{6,})").evaluate(with: phoneNumber) {
                                                
                                                validPhoneNumber = true
                                            } else {
                                                validPhoneNumber = false
                                            }
                                        }
                                    }
                            }
                            
                            if validPhoneNumber == false {
                                HStack {
                                    Image(systemName: "xmark")
                                    Text("Phone number must contain at least 6 numbers")
                                }
                                .foregroundColor(.accentColor)
                            }
                        }
                        .listRowBackground(Color.background)
                    }
                    .padding(.horizontal, 50)
                    
                    Section(header: HStack {
                        Text("Password")
                            .foregroundColor(.black)
                        Text("*")
                            .foregroundColor(.accentColor)
                    }) {
                        VStack(alignment: .leading) {
                            HStack {
                                SecureFieldsView(fieldName: $password, fieldPlaceHolder: "Enter Password", fieldLeftHolder: "Password", isRequired: true)
                                    .disableAutocorrection(true)
                                    .autocapitalization(.none)
                                    .onChange(of: password) { newValue in
                                        if password.count > 7 {
                                            validPassword[0] = true
                                        } else {
                                            validPassword[0] = false
                                        }
                                        
                                        if NSPredicate(format:"SELF MATCHES %@", "^(?=.*[0-9]).{1,}$").evaluate(with: password) {
                                            validPassword[1] = true
                                        } else {
                                            validPassword[1] = false
                                        }
                                        
                                        if NSPredicate(format:"SELF MATCHES %@", "^(?=.*[a-zA-z]).{1,}$").evaluate(with: password) {
                                            validPassword[2] = true
                                        } else {
                                            validPassword[2] = false
                                        }
                                        
                                        if NSPredicate(format:"SELF MATCHES %@", "^(?=.*[!@#$&*?]).{1,}$").evaluate(with: password) {
                                            validPassword[3] = true
                                        } else {
                                            validPassword[3] = false
                                        }
                                    }
                            }
                                
                            if validPassword[0] == true {
                                HStack {
                                    Image(systemName: "checkmark")
                                    Text(passwordCriteria[0])
                                }
                                .foregroundColor(.green)
                            } else {
                                HStack {
                                    Image(systemName: "xmark")
                                    Text(passwordCriteria[0])
                                }
                                .foregroundColor(.accentColor)
                            }

                            if validPassword[1] == true {
                                HStack {
                                    Image(systemName: "checkmark")
                                    Text(passwordCriteria[1])
                                }
                                .foregroundColor(.green)
                            } else {
                                HStack {
                                    Image(systemName: "xmark")
                                    Text(passwordCriteria[1])
                                }
                                .foregroundColor(.accentColor)
                            }

                            if validPassword[2] == true {
                                HStack {
                                    Image(systemName: "checkmark")
                                    Text(passwordCriteria[2])
                                }
                                .foregroundColor(.green)
                            } else {
                                HStack {
                                    Image(systemName: "xmark")
                                    Text(passwordCriteria[2])
                                }
                                .foregroundColor(.accentColor)
                            }

                            if validPassword[3] == true {
                                HStack {
                                    Image(systemName: "checkmark")
                                    Text(passwordCriteria[3])
                                }
                                .foregroundColor(.green)
                            } else {
                                HStack {
                                    Image(systemName: "xmark")
                                    Text(passwordCriteria[3])
                                }
                                .foregroundColor(.accentColor)
                            }
                        }
                    }
                    .padding(.horizontal, 50)
                    .listRowBackground(Color.background)
                    .textCase(nil)

                    
                    Section(header: HStack {
                        Text("Confirm Password")
                            .foregroundColor(.black)
                        Text("*")
                            .foregroundColor(.accentColor)
                    }) {
                        HStack {
                            SecureFieldsView(fieldName: $confirmPassword, fieldPlaceHolder: "Enter Password", fieldLeftHolder: "Confirm Password", isRequired: true)
                                .onChange(of: confirmPassword) { newValue in
                                    if password == confirmPassword {
                                        matchingPassword = true
                                    } else {
                                        matchingPassword = false
                                    }
                                }
                            if matchingPassword == true {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.green)
                            } else {
                                Image(systemName: "x.circle.fill")
                                    .foregroundColor(.accentColor)
                            }
                        }
                    }
                    .padding(.horizontal, 50)
                    .listRowBackground(Color.background)
                    .textCase(nil)


                    HStack {
                        Button(action: {
                            if !firstName.isEmpty &&
                                !lastName.isEmpty &&
                                !emailAddress.isEmpty &&
                                validEmail == true &&
                                !country.isEmpty &&
                                (!state.isEmpty || (!selectedState.isEmpty && selectedState != "Select")) &&
                                roles1 != 0 &&
                                !title.isEmpty &&
                                validOrganizationName == true &&
                                validPhoneNumber == true &&
                                validPassword == [true, true, true, true] &&
                                matchingPassword == true {
                                
                                let newAccount = Account(context: moc)
                                newAccount.id = UUID()
                                newAccount.firstName = firstName
                                newAccount.lastName = lastName
                                newAccount.middleName = middleName
                                newAccount.emailAddress = emailAddress
                                newAccount.country = country
                                newAccount.state = "\(selectedState)"
                                newAccount.city = city
                                newAccount.phoneNumber = phoneNumber
                                newAccount.role = "\(roles[roles1])"
                                newAccount.title = title
                                newAccount.organizationName = organizationName
                                newAccount.password = password
                                
                                try? moc.save()
//                                print(newAccount.name ?? "None")
                                
                                showLoginView()
                            }
                        }) {
                            Text("Sign Up")
                        }
                        .frame(maxWidth: .infinity, minHeight: 60, alignment: .center)
                        .foregroundColor(Color.white)
                        .background(Color.gray)
                        .cornerRadius(8)
                    }
                    .listRowBackground(Color.background)
                    .padding(.horizontal, 50)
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

func showHomePage() {
    if let window = UIApplication.shared.windows.first {
        window.rootViewController = UIHostingController(rootView: HomePage())
        window.makeKeyAndVisible()
    }
}

struct SignUpView_Previews: PreviewProvider {
    static var previews: some View {
        SignUpView()
    }
}
