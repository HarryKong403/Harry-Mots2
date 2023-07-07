import SwiftUI


fileprivate let fps: Double = 15
fileprivate let bunny: [String] = ["CongratulationsPageAnimation1", "CongratulationsPageAnimation2", "CongratulationsPageAnimation3", "CongratulationsPageAnimation4", "CongratulationsPageAnimation5", "CongratulationsPageAnimation6", "CongratulationsPageAnimation7", "CongratulationsPageAnimation8", "CongratulationsPageAnimation9", "CongratulationsPageAnimation10", "CongratulationsPageAnimation11", "CongratulationsPageAnimation12", "CongratulationsPageAnimation13", "CongratulationsPageAnimation14", "CongratulationsPageAnimation15", "CongratulationsPageAnimation16", "CongratulationsPageAnimation17","CongratulationsPageAnimation1", "CongratulationsPageAnimation2", "CongratulationsPageAnimation3", "CongratulationsPageAnimation4", "CongratulationsPageAnimation5", "CongratulationsPageAnimation6", "CongratulationsPageAnimation7", "CongratulationsPageAnimation8", "CongratulationsPageAnimation9", "CongratulationsPageAnimation10", "CongratulationsPageAnimation11", "CongratulationsPageAnimation12", "CongratulationsPageAnimation13", "CongratulationsPageAnimation14", "CongratulationsPageAnimation15", "CongratulationsPageAnimation16", "CongratulationsPageAnimation17","CongratulationsPageAnimation1", "CongratulationsPageAnimation2", "CongratulationsPageAnimation3", "CongratulationsPageAnimation4", "CongratulationsPageAnimation5", "CongratulationsPageAnimation6", "CongratulationsPageAnimation7", "CongratulationsPageAnimation8", "CongratulationsPageAnimation9", "CongratulationsPageAnimation10", "CongratulationsPageAnimation11", "CongratulationsPageAnimation12", "CongratulationsPageAnimation13", "CongratulationsPageAnimation14", "CongratulationsPageAnimation15", "CongratulationsPageAnimation16", "CongratulationsPageAnimation17"]

struct ScreeningCompletionView: View {
    @State private var isActive = false
    @State private var selectedTab: Int?

    @StateObject var session: ScreeningSession
    @State private var startTime: Date = Date().addingTimeInterval(2)
    @State private var currTime: Date = Date()
    private let timer = Timer.publish(every: 1 / fps, on: .main, in: .common).autoconnect()

    @State private var currentBunnyIndex: Int = 0
    @State private var isAnimationComplete = false

    @State private var bunniesRemaining: Int = bunny.count

    //    @State private var currentBunnyIndex1: Int = 0
    //    @State private var currentBunnyIndex2: Int = 0
    //    @State private var currentBunnyIndex3: Int = 0


    var animation: some View {

        ZStack {
            Image("congratulationsBackground")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .border(Color(hue: 0.29, saturation: 0.536, brightness: 0.656, opacity: 0.996), width: 20)
                .cornerRadius(20)


            ForEach(0..<3){index in
                let offsetX = CGFloat(index-1)*150
                if !isAnimationComplete {
                    Image(bunny[max(0, min(Int((currTime.timeIntervalSince1970 - startTime.timeIntervalSince1970) * fps), bunny.count - 1))])
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 350, height: 350)
                        .offset(x: offsetX, y: 0)
                        .opacity(index < currentBunnyIndex ? 0 : 1)
                        .onAppear {
                            DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.4) {
                                withAnimation(.easeIn(duration: 11)) {
                                    currentBunnyIndex += 1
                                }
                            }
                        }
                }

            }
        }
        .onAppear {
            self.startTime = Date();

        }
        .onReceive(timer) { time in
            currTime = time
            if currentBunnyIndex < bunny.count && bunniesRemaining > 0 {
                currentBunnyIndex = Int((currTime.timeIntervalSince1970 - startTime.timeIntervalSince1970) * fps)
                if currentBunnyIndex >= bunny.count {
                    currentBunnyIndex = bunny.count - 1
                }
            }
        }
        .onDisappear {
            self.timer.upstream.connect().cancel()

        }

    }

    var body: some View {

            TabView(selection: $selectedTab) {

                ZStack() {
                    LinearGradient(gradient: Gradient(colors:
                                   [Color("ui-control"), Color("ui-background")]),
                                   startPoint: .topTrailing,
                                   endPoint: .bottomLeading).ignoresSafeArea()

                    //Color.background.ignoresSafeArea()

                    ScrollView{
                        VStack {
                            Text("Congratulations!")
                                .font(.inriaBold)
                                .padding(.bottom, 40)
                                .padding(.top, 150)

                            ZStack{

                                self.animation
                                    .frame(width: 500, height: 500)
                                    .padding(30)
                                    .onReceive(timer) { time in
                                        currTime = time
                                        if Int((currTime.timeIntervalSince1970 - startTime.timeIntervalSince1970) * fps) >= bunny.count {
                                            isAnimationComplete = true
                                            timer.upstream.connect().cancel()
                                        }
                                    }
                                    .onDisappear {
                                        self.timer.upstream.connect().cancel()
                                    }


                                ZStack{
                                    Image(systemName: "checkmark")
                                        .resizable()
                                        .font(Font.title.weight(.bold))
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 33)
                                        .foregroundColor(.white)
                                        .padding()
                                        .background(Circle().fill(Color(hue: 0.29, saturation: 0.536, brightness: 0.656, opacity: 0.996)))

                                    Circle()
                                        .strokeBorder((Color("ui-background")), lineWidth: 6)
                                        .frame(width: 65, height: 65)
                                        .padding()

                                }
                                .offset(x: 0, y: -266.0)

                            }

                            Text("Screening Completed!")
                                .font(.inriaBoldSubtitle)

                            VStack {
                                Button(action: {
                                    isActive = true
                                }) {
                                    Text("See Clinician Assessment")
                                        .font(.custom("InriaSans-Bold", size: 50))
                                        .foregroundColor(.white)
                                        .padding()
                                        .background(Color("ui-complement"))
                                        .cornerRadius(10)
                                }
                                .background(
                                    NavigationLink(destination: ScreeningSubjectiveView(session: session), isActive: $isActive) {
                                        EmptyView()
                                    }
                                        .hidden()
                                )

                                Spacer().frame(minHeight: 250)
                            }

                        }

                    }}
                .navigationBarTitle("Screening Complete")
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


// ORIGIONAL + BUTTON


//import Foundation
//import SwiftUI
//
//
//fileprivate let fps: Double = 15
//fileprivate let names: [String] = ["CongratulationsPageAnimation1", "CongratulationsPageAnimation2", "CongratulationsPageAnimation3", "CongratulationsPageAnimation4", "CongratulationsPageAnimation5", "CongratulationsPageAnimation6", "CongratulationsPageAnimation7", "CongratulationsPageAnimation8", "CongratulationsPageAnimation9", "CongratulationsPageAnimation10", "CongratulationsPageAnimation11", "CongratulationsPageAnimation12", "CongratulationsPageAnimation13", "CongratulationsPageAnimation14", "CongratulationsPageAnimation15", "CongratulationsPageAnimation16", "CongratulationsPageAnimation17"]
//
//struct ScreeningCompletionView: View {
//    @State private var isActive = false
//    @State private var selectedTab: Int?
//
//    @StateObject var session: ScreeningSession
//    @State private var startTime: Date = Date().addingTimeInterval(3)
//    @State private var currTime: Date = Date()
//    private let timer = Timer.publish(every: 1 / fps, on: .main, in: .common).autoconnect()
//
//    var animation: some View {
//
//        ZStack {
//            Image("congratulationsBackground")
//            Image(names[max(0, min(Int((currTime.timeIntervalSince1970 - startTime.timeIntervalSince1970) * fps), names.count - 1))])
//        }
//            .onAppear {
//                self.startTime = Date();
//            }
//            .onReceive(timer) { time in
//                currTime = time
//            }
//            .onDisappear {
//                self.timer.upstream.connect().cancel()
//            }
//    }
//
//    var body: some View {
//
//        TabView(selection: $selectedTab) {
//            ZStack() {
//                Color.background.ignoresSafeArea()
//                VStack {
//
//                    Text("Congratulations!")
//                        .font(.inriaBold)
//                    // .padding(.bottom, 70)
//                    self.animation
//                        .padding(.bottom, 30)
//
//                    Image(systemName: "checkmark")
//                        .resizable()
//                        .aspectRatio(contentMode: .fit)
//                        .frame(width: 50)
//                        .foregroundColor(.white)
//                        .padding()
//                        .background(Circle().fill(.green))
//
//                    Text("Screening Completed!")
//                        .font(.inriaBoldSubtitle)
//
//                    VStack {
//                                Button(action: {
//                                    isActive = true
//                                }) {
//                                    Text("Clinician Assessment")
//                                        .font(.custom("InriaSans-Bold", size: 50))
//                                        .foregroundColor(.white)
//                                        .padding()
//                                        .background(Color("ui-complement"))
//                                        .cornerRadius(10)
//                                }
//                                .background(
//                                    NavigationLink(destination: ScreeningSubjectiveView(session: session), isActive: $isActive) {
//                                        EmptyView()
//                                    }
//                                    .hidden()
//                                )
//
//                                Spacer().frame(minHeight: 250)
//                            }
//
//                }
//
//            }
//            .navigationTitle("Screening Complete")
//            .onAppear {
//                self.session.section = .finished;
//            }
//            .tabItem {}.tag(0)
//            ScreeningSubjectiveView(session: session)
//                .tabItem { }
//                .tag(1)
//            ScreeningConfigureReportView(session: session)
//                .tabItem {}
//                .tag(2)
//        }.tabViewStyle(.page(indexDisplayMode: .never))
//         .ignoresSafeArea()
//
//    }
//}
//
//
//
//struct ScreeningCompletionView_Previews: PreviewProvider {
//    static var previews: some View {
//        let sesion = ScreeningSession()
//        sesion.loadData(bundleName: "modular")
//        return ScreeningCompletionView(session: sesion)
//    }
//}


//  CongratsScreenOption.swift
//  MiddlePages
//
//  Created by yasmin aref on 6/29/23.
//
//
//import Foundation
//import SwiftUI
//
//
//fileprivate let fps: Double = 15
//fileprivate let names: [String] = ["CongratulationsPageAnimation1", "CongratulationsPageAnimation2", "CongratulationsPageAnimation3", "CongratulationsPageAnimation4", "CongratulationsPageAnimation5", "CongratulationsPageAnimation6", "CongratulationsPageAnimation7", "CongratulationsPageAnimation8", "CongratulationsPageAnimation9", "CongratulationsPageAnimation10", "CongratulationsPageAnimation11", "CongratulationsPageAnimation12", "CongratulationsPageAnimation13", "CongratulationsPageAnimation14", "CongratulationsPageAnimation15", "CongratulationsPageAnimation16", "CongratulationsPageAnimation17"]
//
//struct ScreeningCompletionView: View {
//    @State private var isActive = false
//    @State private var selectedTab: Int?
//
//    @StateObject var session: ScreeningSession
//    @State private var startTime: Date = Date().addingTimeInterval(3)
//    @State private var currTime: Date = Date()
//    private let timer = Timer.publish(every: 1 / fps, on: .main, in: .common).autoconnect()
//
//    var animation: some View {
//
//        ZStack {
//            Image("congratulationsBackground")
//            Image(names[max(0, min(Int((currTime.timeIntervalSince1970 - startTime.timeIntervalSince1970) * fps), names.count - 1))])
//        }
//            .onAppear {
//                self.startTime = Date();
//            }
//            .onReceive(timer) { time in
//                currTime = time
//            }
//            .onDisappear {
//                self.timer.upstream.connect().cancel()
//            }
//    }
//
//    var body: some View {
//
//        TabView(selection: $selectedTab) {
//            ZStack() {
//                Color.background.ignoresSafeArea()
//                VStack {
//
//                    Text("Congratulations!")
//                        .font(.inriaBold)
//                    // .padding(.bottom, 70)
//                    self.animation
//                        .padding(.bottom, 30)
//
//                    Image(systemName: "checkmark")
//                        .resizable()
//                        .aspectRatio(contentMode: .fit)
//                        .frame(width: 50)
//                        .foregroundColor(.white)
//                        .padding()
//                        .background(Circle().fill(.green))
//
//                    Text("Screening Completed!")
//                        .font(.inriaBoldSubtitle)
//
//                    VStack {
//                                Button(action: {
//                                    isActive = true
//                                }) {
//                                    Text("Clinician Assessment")
//                                        .font(.custom("InriaSans-Bold", size: 50))
//                                        .foregroundColor(.white)
//                                        .padding()
//                                        .background(Color("ui-complement"))
//                                        .cornerRadius(10)
//                                }
//                                .background(
//                                    NavigationLink(destination: ScreeningSubjectiveView(session: session), isActive: $isActive) {
//                                        EmptyView()
//                                    }
//                                    .hidden()
//                                )
//
//                                Spacer().frame(minHeight: 250)
//                            }
//
//                }
//
//            }
//            .navigationTitle("Screening Complete")
//            .onAppear {
//                self.session.section = .finished;
//            }
//            .tabItem {}.tag(0)
//            ScreeningSubjectiveView(session: session)
//                .tabItem { }
//                .tag(1)
//            ScreeningConfigureReportView(session: session)
//                .tabItem {}
//                .tag(2)
//        }.tabViewStyle(.page(indexDisplayMode: .never))
//         .ignoresSafeArea()
//
//    }
//}
//
//
//
//struct ScreeningCompletionView_Previews: PreviewProvider {
//    static var previews: some View {
//        let sesion = ScreeningSession()
//        sesion.loadData(bundleName: "modular")
//        return ScreeningCompletionView(session: sesion)
//    }
//}
