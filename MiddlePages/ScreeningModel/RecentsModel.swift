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
    @StateObject private var session: SessionModel

    init(bundleName: String, showingScreening: Binding<Bool>!, masterReports: Binding<[ScreeningReport]>!) {
        self.bundleName = bundleName
        self._session = StateObject(wrappedValue: SessionModel(showingScreening: showingScreening, masterReports: masterReports))
    }

    var body: some View {
        MetaView(bundleName: bundleName, session: session)
            .background(Color.gradientBackground.ignoresSafeArea())
    }
}
