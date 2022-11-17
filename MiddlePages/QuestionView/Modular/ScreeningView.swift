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
    /* nil for finished */
    @StateObject private var session: ScreeningSession
    
    //raw json constructor
    init!(json: String) {
        self._session = StateObject(wrappedValue: ScreeningSession(json: json))
    }
    
    //file constructor
    //generally for debugging
    init!(bundleName: String) {
        self._session = StateObject(wrappedValue: ScreeningSession(bundleName: bundleName))
    }
    
    var body: some View {
        if self.session.finished {
            ScreeningCompletionView()
        } else {
            ScreeningQuestionView(question: session.content.questions[0])
        }
    }
}

struct ScreeningView_Previews: PreviewProvider {
    static var previews: some View {
        ScreeningView(bundleName: "csvjson")
    }
}
