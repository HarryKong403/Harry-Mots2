//
//  ScreeningView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/16/22.
//

import Foundation
import SwiftUI

/* either question or congratulation */
struct RecentsModel: View {
    let bundleName: String
    @EnvironmentObject var sessionViewModel: SessionViewModel
    

    init(bundleName: String, showingScreening: Binding<Bool>!, masterReports: Binding<[ScreeningReport]>!) {
        self.bundleName = bundleName
      //  self.sessionViewModel = StateObject(wrappedValue: SessionViewModel(showingScreening: showingScreening, masterReports: masterReports))
    }

    var body: some View {
        MetaView(bundleName: bundleName)
            .background(Color.gradientBackground.ignoresSafeArea())
            .environmentObject(sessionViewModel)
    }
}
