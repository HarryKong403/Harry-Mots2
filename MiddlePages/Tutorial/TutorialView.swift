//
//  TutorialView.swift
//  MiddlePages
//
//  Created by Cameron Candelori on 8/17/22.
//

import SwiftUI

struct TutorialMenuView: View {
  @StateObject private var viewModel = TutorialViewModel()
  @Binding var showTutorial: Bool

  init(showTutorial: Binding<Bool>) {
    self._showTutorial = showTutorial
  }

  var body: some View {
    NavigationView {
      List(viewModel.tutorials[1...]) { tutorial in
        NavigationLink(tutorial.topic) { TutorialView(topic: tutorial) }
      }
      .navigationTitle("Tutorial Topics")
      .toolbar {
        Button("Dismiss", action: { showTutorial.toggle() })
      }
      .accentColor(.blue)
    }
    .navigationViewStyle(.stack)
    .accentColor(.white)
  }
}

struct TutorialView: View {
  var topic: Tutorial

  var body: some View {
    VStack {
      TabView {
        ForEach(topic.pages) { page in
          VStack {
            CardView(page: page)
              .tag(page)
            Spacer().frame(height: 50)
          }
        }
      }
      .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
      .background(Image("bg1")
        .resizable()
        .aspectRatio(contentMode: .fill))

      Spacer().frame(height: 20)
    }
  }
}

struct TutorialView_Previews: PreviewProvider {
  static var previews: some View {
    TutorialMenuView(showTutorial: .constant(true))
    //    TutorialView(topic: TutorialViewModel().tutorials[2])
  }
}
