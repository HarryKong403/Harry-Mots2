//
//  MiddlePagesApp.swift
//  MiddlePages
//
//  Created by Luke Wangsness on 9/28/21.
//

import SwiftUI

@main
struct MiddlePagesApp: App {
    @AppStorage(AppUserDefaultsKeys.onboarding) var shouldPresentOnboarding = true
    
    @StateObject var contentModel = ContentModel()
    
    var body: some Scene {
        WindowGroup {
            HomePage()
                .environmentObject(contentModel)
            .fullScreenCover(isPresented: $shouldPresentOnboarding, onDismiss: nil) {
              OnboardingView()
                .onSkip {
                  shouldPresentOnboarding = false
                }
            }
        }
    }
}
