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
        Form {
            TextFieldsView(fieldName: $email, fieldPlaceHolder: "Enter your email", fieldLeftHolder: "Email")
            TextFieldsView(fieldName: $password, fieldPlaceHolder: "Enter your password", fieldLeftHolder: "Password")
            Button(action: {
               
               }) {
               Text("Sign in")
               }
               .frame(maxWidth: .infinity, maxHeight: 45)
               .background(Color.purple)
               .foregroundColor(.white)
               .scaledToFill()
            Button(action: {
               showSignupView()
               }) {
               Text("Create Account")
               }
               .frame(maxWidth: .infinity, maxHeight: 45)
               .background(Color.purple)
               .foregroundColor(.white)
               .scaledToFill()
        }
        }
        }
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
