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
    @State private var emailAddress = ""
    @State private var country = ""
    @State private var state = ""
    @State private var selectedState = 0
    @State private var city = ""
    @State private var roles1 = 0
    @State private var role = ""
    @State private var organizationName = ""
    @State private var phoneNumber = ""
    @State private var password = ""
    @State private var validPassword = [false, false, false, false]
    @State private var confirmPassword = ""
    @State private var matchingPassword = false
    @State private var passwordCriteria0 = "Must have a minimum of 8 characters"
    @State private var passwordCriteria1 = "Must contain at least one number"
    @State private var passwordCriteria2 = "Must contain at least one letter"
    @State private var passwordCriteria3 = "Must contain at least one special character (!, @, #, $, &, *, ?)"
    
    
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
    
    let USStates = [
        "Select", "AK", "AL", "AR", "AS", "AZ", "CA", "CO", "CT", "DC", "DE", "FL", "GA", "GU", "HI", "IA", "ID", "IL", "IN", "KS", "KY", "LA", "MA", "MD", "ME", "MI", "MN", "MO", "MS", "MT", "NC", "ND", "NE", "NH", "NJ", "NM", "NV", "NY", "OH", "OK", "OR", "PA", "PR", "RI", "SC", "SD", "TN", "TX", "UT", "VA", "VI", "VT", "WA", "WI", "WV", "WY"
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
                            .foregroundColor(.red)
                        Text("indicates a required field")
                            .foregroundColor(.gray)
                    }
                    .font(.custom("InriaSans-Regular", fixedSize: 24))
                }
                .padding(.horizontal, 80)

                Form {
                    Group {
                        Section(header: HStack {
                            Text("*")
                                .foregroundColor(.red)
                            Text("First Name")
                                .foregroundColor(.black)
                        }) {
                            TextFieldsView(fieldName: $firstName, fieldPlaceHolder: "Enter First Name", fieldLeftHolder: "First Name", isRequired: true)
                        }
                        .textCase(nil)
                        
                        Section(header:
                            Text("Middle Name Initial")
                                .foregroundColor(.black)) {
                            TextFieldsView(fieldName: $middleName, fieldPlaceHolder: "Enter Middle Name", fieldLeftHolder: "Middle Name")
                        }
                        .textCase(nil)

                        
                        Section(header: HStack {
                            Text("*")
                                .foregroundColor(.red)
                            Text("Last Name")
                                .foregroundColor(.black)
                        }) {
                            TextFieldsView(fieldName: $lastName, fieldPlaceHolder: "Enter Last Name", fieldLeftHolder: "Last Name", isRequired: true)
                        }
                        .textCase(nil)

                        
                        Section(header: HStack {
                            Text("*")
                                .foregroundColor(.red)
                            Text("Email")
                                .foregroundColor(.black)
                        }) {
                            TextFieldsView(fieldName: $emailAddress, fieldPlaceHolder: "Enter Email Address", fieldLeftHolder: "Email Address", isRequired: true)
                                .keyboardType(.emailAddress)
                        }
                        .textCase(nil)

                    }
                    .padding(.horizontal, 50)
                    
                    Group {
                        Section(header: HStack {
                            Text("*")
                                .foregroundColor(.red)
                            Text("Country")
                                .foregroundColor(.black)
                        }) {
                            Picker("", selection: $country) {
                                Text("Select")
                                    .tag("")
                                ForEach(NSLocale.isoCountryCodes, id: \.self) { country in
                                    Text(NSLocale.current.localizedString(forRegionCode: country) ?? "")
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
                            Text("*")
                                .foregroundColor(.red)
                            Text("State/Province/Prefecture")
                                .foregroundColor(.black)
                        }) {
                            if country == "US" {
                                Picker("", selection: $selectedState) {
                                    ForEach(0 ..< USStates.count) {
                                        Text("\(self.USStates[$0])")
                                    }
                                }
                                .padding(.trailing, 20)

                                .frame(minHeight: 80)
                                .listRowBackground(Color.background)
                                .overlay(RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.black)
                                )
                                .padding(.top, -10)
                            } else {
                                Picker("", selection: $state) {
                                    Text("Select")
                                }
                                .padding(.trailing, 20)

                                .frame(minHeight: 80)
                                .listRowBackground(Color.background)
                                .overlay(RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.black)
                                )
                                .padding(.top, -10)
                            }
                        }
                        .textCase(nil)

                        
                        Section(header:
                            Text("City/Town")
                                .foregroundColor(.black)) {
                            TextFieldsView(fieldName: $city, fieldPlaceHolder: "Enter City", fieldLeftHolder: "City")
                        }
                        .textCase(nil)

                    }
                    .padding(.horizontal, 50)
                    
                    Group {
                        Section(header: HStack {
                            Text("*")
                                .foregroundColor(.red)
                            Text("Role/Title")
                                .foregroundColor(.black)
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

                        
                        Section(header: Text("Organization Name")
                            .foregroundColor(.black)) {
                                TextFieldsView(fieldName: $organizationName, fieldPlaceHolder: "Enter Organization Name", fieldLeftHolder: "Organization Name",isRequired: true)
                            }
                        .textCase(nil)
                        
                        Section(header: Text("Phone Number")
                            .foregroundColor(.black)) {
                                TextFieldsView(fieldName: $phoneNumber, fieldPlaceHolder: "Enter Phone Number", fieldLeftHolder: "Phone Number")
                            }
                        .textCase(nil)
                    }
                    .padding(.horizontal, 50)

                    
                    Section(header: HStack {
                        Text("*")
                            .foregroundColor(.red)
                        Text("Password")
                            .foregroundColor(.black)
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
                                    Text(passwordCriteria0)
                                }
                                .foregroundColor(.green)
                            } else {
                                HStack {
                                    Image(systemName: "xmark")
                                    Text(passwordCriteria0)
                                }
                                .foregroundColor(.red)
                            }

                            
                            if validPassword[1] == true {
                                HStack {
                                    Image(systemName: "checkmark")
                                    Text(passwordCriteria1)
                                }
                                .foregroundColor(.green)
                            } else {
                                HStack {
                                    Image(systemName: "xmark")
                                    Text(passwordCriteria1)
                                }
                                .foregroundColor(.red)
                            }
                            
                            if validPassword[2] == true {
                                HStack {
                                    Image(systemName: "checkmark")
                                    Text(passwordCriteria2)
                                }
                                .foregroundColor(.green)
                            } else {
                                HStack {
                                    Image(systemName: "xmark")
                                    Text(passwordCriteria2)
                                }
                                .foregroundColor(.red)
                            }
                            
                            if validPassword[3] == true {
                                HStack {
                                    Image(systemName: "checkmark")
                                    Text(passwordCriteria3)
                                }
                                .foregroundColor(.green)
                            } else {
                                HStack {
                                    Image(systemName: "xmark")
                                    Text(passwordCriteria3)
                                }
                                .foregroundColor(.red)
                            }
                        }
                    }
                    .padding(.horizontal, 50)
                    .listRowBackground(Color.background)
                    .textCase(nil)

                    
                    Section(header: HStack {
                        Text("*")
                            .foregroundColor(.red)
                        Text("Confirm Password")
                            .foregroundColor(.black)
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
                                    .foregroundColor(.red)
                            }
                        }
                    }
                    .padding(.horizontal, 50)
                    .listRowBackground(Color.background)
                    .textCase(nil)


                    HStack {
                        Button(action: {
                            if validPassword == [true, true, true, true] && matchingPassword == true {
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
