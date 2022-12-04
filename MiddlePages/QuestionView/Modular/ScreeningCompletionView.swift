//
//  ScreeningCompletionView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/16/22.
//

import SwiftUI

struct ScreeningCompletionView: View {
    
    @StateObject var session: ScreeningSession
    
    var body: some View {
        VStack {
            Text("Test Complete!")
                .font(.largeTitle)
           
            VStack {
                NavigationLink(destination: ScreeningSubjectiveView(session: session), tag: ScreeningSession.ScreeningSection.subjectiveAssesment, selection: $session.section) {
                    EmptyView()
                }
                
                Button("Go to clinician assessment") {
                    session.section = .subjectiveAssesment
                }
            }
        }
        .navigationTitle("Screening Complete")
        .onAppear {
            self.session.section = .finished;
        }
    }
}

struct ScreeningCompletionView_Previews: PreviewProvider {
    static var previews: some View {
        let sesion = ScreeningSession()
        sesion.loadData(bundleName: "modular")
        return ScreeningCompletionView(session: sesion)
    }
}
