//
//  ScreeningSubjectiveView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/26/22.
//

import SwiftUI

struct ScreeningSubjectiveView: View {
    @StateObject var session: ScreeningSession
   
    func slider(for question: Binding<ScreeningSubjectiveQuestion>) -> some View {
        
        VStack {
            Text("\(question.wrappedValue.title) [\(Int(question.wrappedValue.answer))]")
            
            HStack {
                Text("1")
                Slider(value: question.answer, in: 1 ... 10, step: 1)
                Text("10")
            }
        }
    }
    
    var body: some View {
        VStack {
            Form {
                ForEach($session.report.subjectiveAssesment.questions, id: \.title) { question in
                    self.slider(for: question)
                }
                
                Button("Finish") {
                    session.section = .report
                }
            }
            
            NavigationLink(destination: ScreeningReportView(session: session), tag: ScreeningSession.ScreeningSection.report, selection: $session.section) {
                EmptyView()
            }
        }
        .navigationTitle("Screening Subjective")
        .onAppear {
            self.session.section = .subjectiveAssesment;
        }
    }
}

struct ScreeningSubjectiveView_Previews: PreviewProvider {
    static var previews: some View {
        let sesion = ScreeningSession()
        sesion.loadData(bundleName: "modular")
        return ScreeningSubjectiveView(session: sesion)
    }
}
