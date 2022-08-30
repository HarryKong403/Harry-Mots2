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
      .navigationTitle("Tutorial Topics")
    }
    .navigationViewStyle(.stack)
    .accentColor(.white)
  }
}

struct CardView: View {
  var page: Tutorial.Page

  var body: some View {
    VStack {
      page.image
        .resizable()
        .scaledToFit()
      VStack {
        Text(page.text)
          .font(.headline)
          .padding(.bottom, 4)
          .fixedSize()
        Text(page.subtext)
          .font(.subheadline)
      }
      .foregroundColor(.white)
      .frame(width: 600, height: 80)
      .multilineTextAlignment(.leading)
      .fixedSize(horizontal: false, vertical: true)
    }
  }
}

struct TutorialView: View {
  var topic: Tutorial

  var body: some View {
    TabView {
      ForEach(topic.pages) { page in
        VStack {
          CardView(page: page)
          Spacer().frame(height: 100)
        }
      }
    }
    .background(Image("bg1")
      .resizable()
      .aspectRatio(contentMode: .fill))
    .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
  }
}

struct TutorialView_Previews: PreviewProvider {
  static var previews: some View {
    TutorialMenuView()
  }
}
