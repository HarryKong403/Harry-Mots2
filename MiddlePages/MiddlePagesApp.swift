//
//  MiddlePagesApp.swift
//  MiddlePages
//
//  Created by Luke Wangsness on 9/28/21.
//

import SwiftUI

enum Scores {
    case low    //includes below 50% SCORES
    case high   //Mean above 70%
    case medium   //symettric scores between 20% - 80%
    case medium2 // Top magnified & not bottom
    case medium3 // nonsymettric scores between 20% - 90%

    case dynamic //demo
}

//var manualScores: Scores = .medium
//TODO
var manualScores: Scores = .low

enum Mode {
    case Screenings
    case PhysicalMappings
}

extension Color {
    static let background = Color("ui-background")
    static let complement = Color("ui-complement")
    static let control = Color("ui-control")
}

extension Font {
    static let inriaBold = Font.custom("InriaSans-Bold", size: 48, relativeTo: .title)
    static let inriaBoldSubtitle = Font.custom("InriaSans-Bold", size: 36, relativeTo: .title)

    static let inriaSmall = Font.custom("InriaSans-Regular", size: 16, relativeTo: .body)
    static let inria = Font.custom("InriaSans-Regular", size: 32, relativeTo: .title)
}

func theme() {
    UITableView.appearance().backgroundColor = .clear
    
    let attributes = [NSAttributedString.Key.font: UIFont(name: "InriaSans-Bold", size: 27)!]
    UINavigationBar.appearance().titleTextAttributes = attributes
    UINavigationBar.appearance().largeTitleTextAttributes = attributes
}

@MainActor
@main
struct MiddlePagesApp: App {
    @AppStorage(AppUserDefaultsKeys.onboarding) var shouldPresentOnboarding = true
    
    // Create the stateobject for CoreData model - stores: account data (SignupView), child profile data (ScreeningSession)
    @StateObject private var dataController = DataController()
    
    @StateObject var sessionViewModel: SessionViewModel = SessionViewModel()
    @StateObject var configureOrderModel: ConfigureOrderViewModel = ConfigureOrderViewModel(OrderItems: [ConfigureOrderModel(name: "Subjective Scoring")])
    @StateObject var photoPickerViewModel: PhotoPickerViewModel = PhotoPickerViewModel()
    @State private var mode: Mode = .Screenings
    var body: some Scene {
        WindowGroup {
            if mode == .PhysicalMappings {
                //PhysicalMappings()
            } else {
                HomePage()
                    .environmentObject(sessionViewModel)
                    .environment(\.managedObjectContext, dataController.container.viewContext)
                    .background(Color.gradientBackground.ignoresSafeArea())
                    .environmentObject(configureOrderModel)
                    .environmentObject(photoPickerViewModel).environmentObject(sessionViewModel)
                    .onAppear {
                        theme()
                    }
                    .fullScreenCover(isPresented: $shouldPresentOnboarding, onDismiss: nil) {
                        OnboardingView()
                            .onSkip {
                                shouldPresentOnboarding = false
                            }
                    }
            }
        }
    }
}
