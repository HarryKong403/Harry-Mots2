//
//  ScreeningView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/16/22.
//

import SwiftUI

//either question
//or congratulation
struct ScreeningView: View {
    let bundleName: String
    @StateObject private var session: ScreeningSession
    
    init(bundleName: String, showingScreening: Binding<Bool>!, masterReports: Binding<[ScreeningReport]>!) {
        self.bundleName = bundleName
        self._session = StateObject(wrappedValue: ScreeningSession(showingScreening: showingScreening, masterReports: masterReports))
    }
    
    var body: some View {
        ScreeningMetaView(bundleName: bundleName, session: session)
            .background(Color.background.ignoresSafeArea())
    }
}

struct ScreeningView_Previews: PreviewProvider {
    static var previews: some View {
        ScreeningView(bundleName: "modular", showingScreening: nil, masterReports: nil)
    }
}
