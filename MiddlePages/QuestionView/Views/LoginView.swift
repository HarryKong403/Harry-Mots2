//
//  LoginView.swift
//  MiddlePages
//
//  Created by Marcus Grant on 10/22/22.
//

import SwiftUI

struct LoginView: View {
    
    @State private var email = ""
    @State private var password = ""
    
    var body: some View {
        VStack {
            Text("Sign-up/ Log-in")
                .font(.title2)
                .fontWeight(.semibold)
            VStack(alignment: .leading) {
                Button(action: showButtonsView) {
                    Text("< Back")
                }
                .padding(.horizontal)
                
                Spacer().frame(maxHeight: 100)
                
                Form {
                    TextFieldsView(fieldName: $email, fieldPlaceHolder: "Enter your email", fieldLeftHolder: "Email")
                    
                    Section(header: HStack {
                        Text("Password")
                            .textCase(nil)
                            .foregroundColor(.black)
                    }) {
                        SecureFieldsView(fieldName: $password, fieldPlaceHolder: "Enter your password", fieldLeftHolder: "Password")
                    }
                }
                .themed("Log In")
            
                HStack(alignment: .center) {
                    Button("Sign In") {
                        
                    }
                    .font(.inria)
                    .padding()
                    
                    Button("Create Account") {
                        showSignupView()
                    }
                    .font(.inria)
                    .foregroundColor(.black)
                }
                .frame(maxWidth: .infinity)
                
                Spacer()
            }
        }
        .background(Color.background.ignoresSafeArea())
    }
}
func showButtonsView1() {
    if let window = UIApplication.shared.windows.first {
        window.rootViewController = UIHostingController(rootView: ButtonsView())
        window.makeKeyAndVisible()
    }
}
func showSignupView() {
    if let window = UIApplication.shared.windows.first {
        window.rootViewController = UIHostingController(rootView: SignUpView())
        window.makeKeyAndVisible()
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
    }
}
