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
            Text("\(question.wrappedValue.title)")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.inriaBoldSubtitle)
           
            HStack {
                /*
                Toggle(isOn: question.notApplicable) {
                    Text("N/A")
                        .frame(maxWidth: 50, alignment: .leading)
                }
                .frame(maxWidth: 90, alignment: .leading)
                .padding(.trailing)
                 */
                
                Text("1")
                    .font(.inria)
                Slider(value: question.answer, in: 1 ... 10, step: 1)
                    .padding(.horizontal)
                Text("10")
                    .font(.inria)
            }
            
            Text("Current Rating: \(Int(question.wrappedValue.answer))")
                .font(.inria)
        }
        .padding()
    }
    
    var body: some View {
        ZStack {
            Color.background.ignoresSafeArea()
            
            
            VStack {
                Text("Compared to other children this age, how would you rate this child in the following categories?")
                    .font(.inria)
                    .multilineTextAlignment(.center)
                    .frame(width: 400)
                
                
                VStack {
                    ForEach($session.report.subjectiveAssesment.questions, id: \.title) { question in
                        self.slider(for: question)
                    }
                }.padding()
                
                Button("Finish") {
                    session.section = .report
                }
                .font(.inriaBold)
                                
                NavigationLink(destination: ScreeningReportView(session: session), tag: ScreeningSession.ScreeningSection.report, selection: $session.section) {
                    EmptyView()
                }
            }
        }
        .navigationTitle("Specialist's Evaluation")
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
