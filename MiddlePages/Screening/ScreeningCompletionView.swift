//
//  ScreeningCompletionView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/16/22.
//

import SwiftUI

fileprivate let fps: Double = 15
fileprivate let names: [String] = ["CongratulationsPageAnimation1", "CongratulationsPageAnimation2", "CongratulationsPageAnimation3", "CongratulationsPageAnimation4", "CongratulationsPageAnimation5", "CongratulationsPageAnimation6", "CongratulationsPageAnimation7", "CongratulationsPageAnimation8", "CongratulationsPageAnimation9", "CongratulationsPageAnimation10", "CongratulationsPageAnimation11", "CongratulationsPageAnimation12", "CongratulationsPageAnimation13", "CongratulationsPageAnimation14", "CongratulationsPageAnimation15", "CongratulationsPageAnimation16", "CongratulationsPageAnimation17"]

struct ScreeningCompletionView: View {
    @State private var selectedTab: Int?
    
    @StateObject var session: ScreeningSession
    @State private var startTime: Date = Date().addingTimeInterval(3)
    @State private var currTime: Date = Date()
    private let timer = Timer.publish(every: 1 / fps, on: .main, in: .common).autoconnect()
    
    var animation: some View {
        ZStack {
            Image("congratulationsBackground")
            Image(names[max(0, min(Int((currTime.timeIntervalSince1970 - startTime.timeIntervalSince1970) * fps), names.count - 1))])
        }
            .onAppear {
                self.startTime = Date();
            }
            .onReceive(timer) { time in
                currTime = time
            }
            .onDisappear {
                self.timer.upstream.connect().cancel()
            }
    }
    
    var body: some View {
        TabView(selection: $selectedTab) {
            ZStack() {
                Color.background.ignoresSafeArea()
                VStack {
                    self.animation
                        .padding(.bottom, 30)
                    Text("Congratulations!")
                        .font(.inriaBold)
                    // .padding(.bottom, 70)
                    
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
//                        NavigationLink(destination: ScreeningSubjectiveView(session: session), tag: ScreeningSession.ScreeningSection.subjectiveAssessment, selection: $session.section) {
//                            EmptyView()
//                        }
                        NavigationLink(destination: ScreeningSubjectiveView(session: session)) {
                            Text("Clinician Assessment")
                                .font(.custom("InriaSans-Bold", size: 50))
                                .foregroundColor(.orange)
                        }
//                        Button("Clinician Assessment") {
//                            session.section = .subjectiveAssessment
//                        }
//                        .font(.inriaBold)
                    }
                    Spacer().frame(minHeight: 250)
                    
                }
                
            }
            .navigationTitle("Screening Complete")
            .onAppear {
                self.session.section = .finished;
            }
            .tabItem {}.tag(0)
            ScreeningSubjectiveView(session: session)
                .tabItem { }
                .tag(1)
            ScreeningConfigureReportView(session: session)
                .tabItem {}
                .tag(2)
        }.tabViewStyle(.page(indexDisplayMode: .never))
         .ignoresSafeArea()
            
    }
}



struct ScreeningCompletionView_Previews: PreviewProvider {
    static var previews: some View {
        let sesion = ScreeningSession()
        sesion.loadData(bundleName: "modular")
        return ScreeningCompletionView(session: sesion)
    }
}
