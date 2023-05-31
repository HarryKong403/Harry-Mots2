//
//  LoginView.swift
//  MiddlePages
//
//  Created by Marcus Grant on 10/22/22.
//

import SwiftUI
import CoreData

struct LoginView: View {
    @FetchRequest(sortDescriptors: []) var accounts: FetchedResults<Account>
    
    @State private var showSignUpView = false
    @State private var email = ""
    @State private var password = ""
    
    var login = false
        
    var body: some View {
        if showSignUpView {
            SignUpView()
        } else {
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
                        TextFieldsView(fieldName: $email, fieldPlaceHolder: "", fieldLeftHolder: "Email")
                        
                        Section(header: HStack {
                            Text("Password")
                                .textCase(nil)
                                .foregroundColor(.black)
                        }) {
                            SecureFieldsView(fieldName: $password, fieldPlaceHolder: "", fieldLeftHolder: "Password")
                        }
                    }
                    .themed("Log In")
                    
                    HStack(alignment: .center) {
                        Button("Sign In") {

                        }
                        .font(.inria)
                        .padding()
                               
                        
                        Button(action: {
                            self.showSignUpView.toggle()
                        }, label: {
                            Text("Create Account")
                        })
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
}


func showButtonsView1() {
    if let window = UIApplication.shared.windows.first {
        window.rootViewController = UIHostingController(rootView: ButtonsView())
        window.makeKeyAndVisible()
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
    }
}
