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
        ZStack {
            Color.background.ignoresSafeArea()
            
            VStack {
                Text("Congratulations!")
                    .font(.inriaBold)
                
                Image(systemName: "checkmark")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 50)
                    .foregroundColor(.white)
                    .padding()
                    .background(Circle().fill(.green))
                
                Text("Screening Completed!")
                    .font(.inriaBoldSubtitle)
                
                VStack {
                    NavigationLink(destination: ScreeningSubjectiveView(session: session), tag: ScreeningSession.ScreeningSection.subjectiveAssesment, selection: $session.section) {
                        EmptyView()
                    }
                    
                Spacer()
                        .frame(height: 200)
                    
                Button("Clinician Assesment") {
                    session.section = .subjectiveAssesment
                }
                .font(.inriaBold)
                    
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
