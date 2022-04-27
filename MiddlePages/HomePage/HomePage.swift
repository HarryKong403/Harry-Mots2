//
//  ContentView.swift
//  slps2V2
//
//  Created by Edmond Lin on 8/29/21.
//

import SwiftUI
import AVFoundation


struct HomePage: View {
    @State var audioPlayer: AVAudioPlayer!
    @State private var showAnim = false
    @State private var isHidden = false
    @State private var isToggle = false

    @State var showScreenings = false
    
    var images : [String] = ["Beppe", "animation1", "animation2","animation3","animation4","animation5","animation6","animation7","animation8","animation9","animation10","animation11","animation12","animation13","animation14","animation15","Beppe-1"]

    var body: some View {
//        NavigationView {
        if showScreenings {
            RecentScreeningView(showScreenings: $showScreenings)
        } else {
            ZStack {
//                NavigationLink(destination: RecentScreeningView(recentScreenings: recentScreenings), isActive: self.$showScreenings) {
//                    EmptyView()
//                }
                VStack {
                    Image("BckgImageSvg-2")
                    .resizable()
                    .padding(.bottom, 130)
                    .background(Color(#colorLiteral(red: 0.721568644, green: 0.8862745166, blue: 0.5921568871, alpha: 1)))
                    .ignoresSafeArea()
                }
                VStack{
                    Spacer()
                    HStack {
                        Button(action: {
                        }, label: {
                            Image("setting")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 110, height:110)
                            .offset(x: 50)
                        })
                        Spacer()
                        Button(action: {
                            self.showScreenings.toggle()
                        }, label: {
                            Image("play")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 110, height:110)
                        })
                        Spacer()
                        Button(action: {
                        }, label: {
                            Image("info")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 110, height:110)
                            .offset(x: -50)
                        })
                    }.offset(y:7)
                }
                AnimatedImage(imageNames: images).opacity(isHidden ? 0 : 1)
                    .onTapGesture {
                        isHidden = true
                        showAnim = true
                }
                /*
                   AnimatedImage(imageNames: images).re
                    Button(action: {
                        showAnim.toggle()
                    }, label: {
                
                        AnimatedImage(imageNames: images)
                        Text("")
                        .scaledToFit()
                        .frame(width: 500, height: 500)
                            .layoutPriority(0)
                    })
                
                    .layoutPriority(0)
                    .offset(x: -270, y: 260)
                */
                if(showAnim) {
                    AnimatedImage(imageNames: images)
                    .onTapGesture {
                        showAnim = false
                        isHidden = false
                    }
                }
            }
        }
            
//        }
//        .navigationViewStyle(StackNavigationViewStyle())
//        .environment(\.rootPresentationMode, self.$showScreenings)
//        .environmentObject(recentScreenings)
    }
}

// Animate Image Helper
struct AnimatedImage: View {
  @State var audioPlayer: AVAudioPlayer!
  @State private var image: Image?
  let imageNames: [String]

  var body: some View {
    Group {
        ZStack {
            if(image == Image("animation1")) {
          image?
              .resizable()
              .scaledToFit()
              .frame(width: 300, height:300)
              .offset(x: -260, y: 260)
            }
            else if(image == Image("animation2")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: -240, y: 240)
            }
            else if(image == Image("animation3")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: -200, y: 220)
            }
            else if(image == Image("animation4")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: -140, y: 170)
            }
            else if(image == Image("animation5")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: -100, y: 170)
            }
            else if(image == Image("animation6")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: -50, y: 170)
            }
            else if(image == Image("animation7")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x:0, y: 170)
            }
            else if(image == Image("animation8")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: 30, y: 210)
            }
            else if(image == Image("animation9")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: 50, y: 260)
            }
            else if(image == Image("animation10")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: 50, y: 260)
            }
            else if(image == Image("animation11")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: -40, y: 260)
            }
            else if(image == Image("animation12")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: -40, y: 270)
            }
            else if(image == Image("animation12")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: -100, y: 260)
            }
            else if(image == Image("animation13")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: -100, y: 270)
            }
            else if(image == Image("animation14")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: -170, y: 260)
            }
            else if(image == Image("animation15")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: -170, y: 270)
            }
            else if(image == Image("animation16")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: -230, y: 260)
            }
            else if(image == Image("animation17")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height:300)
                    .offset(x: -230, y: 270)
            }
            else if(image == Image("Beppe-1")){
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 225, height:225)
                    .offset(x: -230, y: 270)
            }
            else {
                image?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 225, height:225)
                    .offset(x: -230, y: 270)
                   // .hidden()
                   // .layoutPriority(1)
            }
        }.onAppear(perform: {
            self.animate()
            playSounds("beppe")
        })
     }
  }

 // Plays sound func
 func playSounds(_ soundFileName : String) {
        guard let soundURL = Bundle.main.url(forResource: soundFileName, withExtension: ".mp3") else {
            fatalError("Unable to find \(soundFileName) in bundle")
        }

        do {
            audioPlayer = try AVAudioPlayer(contentsOf: soundURL)
        } catch {
            print(error.localizedDescription)
        }
        audioPlayer.play()
    }

  // Animate function
  private func animate() {
    var imageIndex: Int = 0
    //0.025
    //0.03
    Timer.scheduledTimer(withTimeInterval: 0.07, repeats: true) { timer in
      if imageIndex < self.imageNames.count {
        self.image = Image(self.imageNames[imageIndex])
            imageIndex += 1
      }
      else {
        timer.invalidate()
      }
    }
  }
}

//struct ContentView_Previews: PreviewProvider {
//    static var previews: some View {
//        HomePage()
//    }
//}
