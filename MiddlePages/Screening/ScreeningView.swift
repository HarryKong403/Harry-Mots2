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
    
    init(bundleName: String, masterReports: Binding<[ScreeningReport]>!) {
        self.bundleName = bundleName
        self._session = StateObject(wrappedValue: ScreeningSession(masterReports: masterReports))
    }
    
    var body: some View {
        ScreeningMetaView(bundleName: bundleName, session: session)
    }
}

struct ScreeningView_Previews: PreviewProvider {
    static var previews: some View {
        ScreeningView(bundleName: "modular", masterReports: nil)
    }
}
