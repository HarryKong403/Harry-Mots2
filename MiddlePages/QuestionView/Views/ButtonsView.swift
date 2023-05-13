//
//  ButtonsView.swift
//  MiddlePages
//
//  Created by Marcus Grant on 10/22/22.
//

import SwiftUI

struct ButtonsView: View {
    
    @State private var showSettingsView = false
    @State private var showStatisticsPage = false
    @State private var showLoginView = false
    @State private var showPresetView = false
    @State private var showHomePage = false
    var body: some View {
        if showSettingsView {
            SettingsView()
        } else if showStatisticsPage {
            StatisticsReportView()
        } else if showLoginView {
            LoginView()
        } else if showPresetView {
            PresetsView()
        } else if showHomePage {
            HomePage()
        } else {
            VStack {
                Text("Configurations, Communications, and Statistics")
                    .font(.title2)
                    .fontWeight(.semibold)
            Button(action: goBack) {
                Text("< Home")
            }
            .padding(.horizontal)
            .frame(maxWidth: .infinity, alignment: .topLeading)
            .padding(.vertical)
            
           

//        HStack {
            VStack {
            Button(action: {
                self.showSettingsView.toggle()
            },label: {
                Image("settings1")
            })
            .font(.system(size: 45))
                Text("""
            Adjust settings
            """)
                .fontWeight(.semibold)
                Text("Customize the application to fit your need by setting: Color modes/contrast. Enable/disable certain categories of questions/tasks based on your country and state/province/prefecture regulations. Continuous, On-demand, or no audio recording Set minimum score to pass (need admin login) If Text-To-Speech is used, then various voices, speed volume, and pitch can be adjusted. etc.")
                .padding()
                Divider()
            }
            .padding(.horizontal)
            VStack {
            Button(action: {
                self.showStatisticsPage.toggle()
            }, label: {
               Image("bars")
                    .font(.system(size: 45))
            })
                Text("Statistics Report")
                    .fontWeight(.semibold)
                Text("Once you have used the application, and generated a few reports for children's parents/caretakers, and/or school teachers/primary care physicians, then you can use this feature to generate customized graphs and reports for yourself to show your management, where you are able to compare a multitude of children based on various parameters, and how much you have accomplished, based on parameters")
                    .padding()
                Divider()
            }
            .padding(.horizontal)
            
            VStack {
            Button(action: {
                self.showLoginView.toggle()
            }, label: {
               Image("login1")
                    .font(.system(size: 45))
            })
                Text("Login/Sign-up")
                    .fontWeight(.semibold)
                Text("Register and connect to our secure server, so that the below information would be securely uploaded and stored for various more advanced data processing, and report generation.")
                    .padding()
                Divider()
            }
            .padding(.horizontal)
            
            VStack {
            Button(action: {
                self.showPresetView.toggle()
            }, label: {
               Image("presets1")
                    .font(.system(size: 45))
            })
                Text("Set Presets")
                    .fontWeight(.semibold)
                Text("To reduce the repetition of entering the same information multiple time for the child's profile, various information can be pre-defined and would autofill the child's profile page.")
                    .padding()
            }
            Spacer()
 //       }
    }
        }
    }
}


func goBack() {
    if let window = UIApplication.shared.windows.first {
        window.rootViewController = UIHostingController(rootView: HomePage())
        window.makeKeyAndVisible()
    }
}

struct ButtonsView_Previews: PreviewProvider {
    static var previews: some View {
        ButtonsView()
    }
}
