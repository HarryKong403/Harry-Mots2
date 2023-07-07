//
//  TutorialView.swift
//  MiddlePages
//
//  Created by Cameron Candelori on 8/17/22.
//

import SwiftUI

struct TutorialMenuView: View {
  @StateObject private var viewModel = TutorialViewModel()

  var body: some View {
    NavigationView {
        List(viewModel.tutorials) { tutorial in
        NavigationLink(tutorial.topic) { TutorialView(topic: tutorial) }
      }
      .navigationTitle("OTS2 User Manual")
    }
    .navigationViewStyle(.stack)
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

      Spacer().frame(height: 20)
    }
  }
}

struct TutorialView_Previews: PreviewProvider {
  static var previews: some View {
      Group {
          TutorialMenuView()
          TutorialView(topic: TutorialViewModel().tutorials[0])
      }
  }
}
