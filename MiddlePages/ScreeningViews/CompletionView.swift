import Foundation
import SwiftUI


fileprivate let fps: Double = 15
fileprivate let names: [String] = ["CongratulationsPageAnimation1", "CongratulationsPageAnimation2", "CongratulationsPageAnimation3", "CongratulationsPageAnimation4", "CongratulationsPageAnimation5", "CongratulationsPageAnimation6", "CongratulationsPageAnimation7", "CongratulationsPageAnimation8", "CongratulationsPageAnimation9", "CongratulationsPageAnimation10", "CongratulationsPageAnimation11", "CongratulationsPageAnimation12", "CongratulationsPageAnimation13", "CongratulationsPageAnimation14", "CongratulationsPageAnimation15", "CongratulationsPageAnimation16", "CongratulationsPageAnimation17"]

struct CompletionView: View {
    @State private var isActive = false
    @State private var selectedTab: Int?

    @StateObject var session: SessionModel
    @State private var startTime: Date = Date().addingTimeInterval(3)
    @State private var currTime: Date = Date()
    private let timer = Timer.publish(every: 1 / fps, on: .main, in: .common).autoconnect()

    var animation: some View {

        ZStack {
            Image("congratulationsBackground")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .border(Color(hue: 0.29, saturation: 0.536, brightness: 0.656, opacity: 0.996), width: 20)
                            .cornerRadius(20)


            Image(names[max(0, min(Int((currTime.timeIntervalSince1970 - startTime.timeIntervalSince1970) * fps), names.count - 1))])
                .resizable()
                .scaledToFit()
                .frame(width: 350, height: 350)
                //.padding([.top, .leading], 50)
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
                LinearGradient(gradient: Gradient(colors:
                                                    [Color("ui-control"), Color("ui-background")]),
                               startPoint: .topTrailing,
                               endPoint: .bottomLeading).ignoresSafeArea()
                //                Color.background.ignoresSafeArea()

                VStack {
                    ScrollView{
                        Text("Congratulations!")
                            .font(.inriaBold)
                            .padding(.bottom, 40)
                            .padding(.top, 150)
                        
                        animationBox
                            .frame(alignment: .center)
                    

                        Text("Screening Completed!")
                            .font(.inriaBoldSubtitle)

                        startButton

                    }

                }}
            .navigationTitle("Screening Complete")
            .onAppear {
                self.session.section = .finished;
            }
            .tabItem {}.tag(0)
            SubjectiveView(session: session)
                .tabItem { }
                .tag(1)
            ConfigureReportView(session: session)
                .tabItem {}
                .tag(2)
        }.tabViewStyle(.page(indexDisplayMode: .never))
         .ignoresSafeArea()

    }
}

extension CompletionView{
    var animationBox: some View{
        ZStack{
            self.animation
                .frame(width: 500, height: 500)
                .padding(30)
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
        
    }
}

extension CompletionView{
    var startButton: some View{
        VStack {
            Button(action: {
                isActive = true
            }) {
                Text("Start Clinician Assessment")
                    .font(.custom("InriaSans-Bold", size: 50))
                    .foregroundColor(.white)
                    .padding()
                    .background(Color("ui-complement"))
                    .cornerRadius(10)
            }
            .background(
                NavigationLink(destination: SubjectiveView(session: session), isActive: $isActive) {
                    EmptyView()
                }
                    .hidden()
            )

            Spacer().frame(minHeight: 250)
        }

    }
}
struct CompletionView_Previews: PreviewProvider {
    static var previews: some View {
        let sesion = SessionModel()
        sesion.loadData(bundleName: "modular")
        return CompletionView(session: sesion)
    }
}
